output "url" {
  description = "Public URL of the Paperclip instance."
  value       = local.public_url
}

output "aws_region" {
  value = var.aws_region
}

output "ecr_repository_url" {
  description = "Push the paperclip-server image here."
  value       = aws_ecr_repository.app.repository_url
}

output "ecs_cluster_name" {
  value = aws_ecs_cluster.this.name
}

output "ecs_service_name" {
  value = aws_ecs_service.app.name
}

output "container_name" {
  value = local.container_name
}

output "cpu_architecture" {
  value = var.cpu_architecture
}

output "alb_dns_name" {
  value = aws_lb.this.dns_name
}

output "db_endpoint" {
  description = "Private RDS endpoint (reachable only from the Paperclip tasks)."
  value       = aws_db_instance.this.address
}

output "efs_file_system_id" {
  value = aws_efs_file_system.data.id
}

output "log_group" {
  value = aws_cloudwatch_log_group.app.name
}

output "web_acl_arn" {
  value = aws_wafv2_web_acl.this.arn
}
