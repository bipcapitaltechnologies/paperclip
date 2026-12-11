resource "random_password" "better_auth" {
  length  = 64
  special = false
}

resource "random_password" "tool_action_signing" {
  length  = 64
  special = false
}

locals {
  database_url = "postgresql://${aws_db_instance.this.username}:${random_password.db.result}@${aws_db_instance.this.address}:${aws_db_instance.this.port}/${aws_db_instance.this.db_name}?sslmode=require"

  # Secret env vars Terraform generates itself.
  generated_secrets = {
    DATABASE_URL                         = local.database_url
    BETTER_AUTH_SECRET                   = random_password.better_auth.result
    PAPERCLIP_TOOL_ACTION_SIGNING_SECRET = random_password.tool_action_signing.result
  }

  # Keys are not secret; only the values are.
  optional_secret_names = nonsensitive(toset(keys(var.app_secret_values)))
}

resource "aws_secretsmanager_secret" "generated" {
  for_each = toset(["DATABASE_URL", "BETTER_AUTH_SECRET", "PAPERCLIP_TOOL_ACTION_SIGNING_SECRET"])

  name                    = "${local.name}/${lower(replace(each.key, "_", "-"))}"
  recovery_window_in_days = 7
}

resource "aws_secretsmanager_secret_version" "generated" {
  for_each = aws_secretsmanager_secret.generated

  secret_id     = each.value.id
  secret_string = local.generated_secrets[each.key]
}

resource "aws_secretsmanager_secret" "optional" {
  for_each = local.optional_secret_names

  name                    = "${local.name}/${lower(replace(each.key, "_", "-"))}"
  recovery_window_in_days = 7
}

resource "aws_secretsmanager_secret_version" "optional" {
  for_each = aws_secretsmanager_secret.optional

  secret_id     = each.value.id
  secret_string = var.app_secret_values[each.key]
}

locals {
  container_secrets = concat(
    [for k, s in aws_secretsmanager_secret.generated : { name = k, valueFrom = s.arn }],
    [for k, s in aws_secretsmanager_secret.optional : { name = k, valueFrom = s.arn }],
  )

  secret_arns = concat(
    [for s in aws_secretsmanager_secret.generated : s.arn],
    [for s in aws_secretsmanager_secret.optional : s.arn],
  )
}
