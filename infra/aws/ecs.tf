resource "aws_cloudwatch_log_group" "app" {
  name              = "/ecs/${local.name}"
  retention_in_days = var.log_retention_days
}

resource "aws_ecs_cluster" "this" {
  name = local.name
}

locals {
  container_name = "${local.name}-server"

  base_environment = {
    NODE_ENV                       = "production"
    HOST                           = "0.0.0.0"
    PORT                           = "3100"
    SERVE_UI                       = "true"
    PAPERCLIP_HOME                 = "/paperclip"
    PAPERCLIP_INSTANCE_ID          = "default"
    PAPERCLIP_CONFIG               = "/paperclip/instances/default/config.json"
    PAPERCLIP_DEPLOYMENT_MODE      = "authenticated"
    PAPERCLIP_DEPLOYMENT_EXPOSURE  = var.deployment_exposure
    PAPERCLIP_PUBLIC_URL           = local.public_url
    PAPERCLIP_MIGRATION_AUTO_APPLY = "true"
    HEARTBEAT_SCHEDULER_ENABLED    = "true"
  }

  environment = merge(
    local.base_environment,
    var.disable_sign_up ? { PAPERCLIP_AUTH_DISABLE_SIGN_UP = "true" } : {},
    var.extra_environment,
  )
}

resource "aws_ecs_task_definition" "app" {
  family                   = local.container_name
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = var.task_cpu
  memory                   = var.task_memory
  execution_role_arn       = aws_iam_role.execution.arn
  task_role_arn            = aws_iam_role.task.arn

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = var.cpu_architecture
  }

  ephemeral_storage {
    size_in_gib = var.task_ephemeral_storage_gb
  }

  volume {
    name = "paperclip-data"

    efs_volume_configuration {
      file_system_id     = aws_efs_file_system.data.id
      root_directory     = "/"
      transit_encryption = "ENABLED"
    }
  }

  container_definitions = jsonencode([{
    name      = local.container_name
    image     = "${aws_ecr_repository.app.repository_url}:${var.image_tag}"
    essential = true

    portMappings = [{ containerPort = 3100, protocol = "tcp" }]

    environment = [for k in sort(keys(local.environment)) : { name = k, value = local.environment[k] }]
    secrets     = local.container_secrets

    mountPoints = [{
      sourceVolume  = "paperclip-data"
      containerPath = "/paperclip"
      readOnly      = false
    }]

    healthCheck = {
      command     = ["CMD-SHELL", "curl -f http://localhost:3100/api/health || exit 1"]
      interval    = 30
      timeout     = 5
      retries     = 3
      startPeriod = 120
    }

    stopTimeout = 60

    logConfiguration = {
      logDriver = "awslogs"
      options = {
        awslogs-group         = aws_cloudwatch_log_group.app.name
        awslogs-region        = var.aws_region
        awslogs-stream-prefix = "server"
      }
    }
  }])

  depends_on = [aws_efs_mount_target.data]
}

resource "aws_ecs_service" "app" {
  name                   = local.container_name
  cluster                = aws_ecs_cluster.this.id
  task_definition        = aws_ecs_task_definition.app.arn
  desired_count          = var.desired_count
  launch_type            = "FARGATE"
  platform_version       = "LATEST"
  enable_execute_command = true
  propagate_tags         = "SERVICE"

  health_check_grace_period_seconds  = 180
  deployment_minimum_healthy_percent = 100
  deployment_maximum_percent         = 200

  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }

  network_configuration {
    subnets          = aws_subnet.app[*].id
    security_groups  = [aws_security_group.app.id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.app.arn
    container_name   = local.container_name
    container_port   = 3100
  }

  depends_on = [
    aws_lb_listener.https,
    aws_iam_role_policy.execution_secrets,
    # The task definition references only the secret ARNs. Without these the
    # service can start before the values exist and fail with
    # "can't find the specified secret value for staging label: AWSCURRENT".
    aws_secretsmanager_secret_version.generated,
    aws_secretsmanager_secret_version.optional,
    aws_route_table_association.app,
    aws_route.app_nat,
  ]
}
