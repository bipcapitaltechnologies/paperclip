variable "name" {
  description = "Prefix for every resource name in this stack."
  type        = string
  default     = "paperclip"
}

variable "aws_region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-east-2"
}

variable "tags" {
  description = "Extra tags applied to every resource."
  type        = map(string)
  default     = {}
}

# --- DNS / TLS ---------------------------------------------------------------

variable "hosted_zone_name" {
  description = "Existing public Route 53 hosted zone that owns domain_name."
  type        = string
}

variable "domain_name" {
  description = "Fully qualified hostname Paperclip is served on."
  type        = string
}

# --- Access control ------------------------------------------------------------

variable "allowed_cidrs" {
  description = "IPv4 CIDRs allowed through the WAF and the load balancer security group. Everything else is blocked."
  type        = list(string)

  validation {
    condition     = length(var.allowed_cidrs) > 0 && alltrue([for c in var.allowed_cidrs : can(cidrhost(c, 0))])
    error_message = "allowed_cidrs must contain at least one valid IPv4 CIDR."
  }
}

# --- Network -----------------------------------------------------------------

variable "vpc_cidr" {
  description = "CIDR block for the new VPC."
  type        = string
  default     = "10.40.0.0/16"
}

# --- Database ----------------------------------------------------------------

variable "db_instance_class" {
  description = "RDS instance class. db.t4g.micro is the smallest class RDS for PostgreSQL 17 offers."
  type        = string
  default     = "db.t4g.micro"
}

variable "db_engine_version" {
  description = "PostgreSQL major version. Minor versions upgrade automatically."
  type        = string
  default     = "17"
}

variable "db_allocated_storage_gb" {
  description = "Initial gp3 storage in GB (20 is the RDS minimum)."
  type        = number
  default     = 20
}

variable "db_max_allocated_storage_gb" {
  description = "Upper bound for storage autoscaling in GB."
  type        = number
  default     = 100
}

variable "db_backup_retention_days" {
  description = "Days of automated RDS backups to keep."
  type        = number
  default     = 7
}

variable "db_deletion_protection" {
  description = "Block accidental deletion of the database. Set false before `terraform destroy`."
  type        = bool
  default     = true
}

# --- Application -------------------------------------------------------------

variable "image_tag" {
  description = "Tag of the paperclip-server image in ECR to run."
  type        = string
  default     = "latest"
}

variable "cpu_architecture" {
  description = "Fargate CPU architecture. Must match the --platform the image was built for (X86_64 = linux/amd64, ARM64 = linux/arm64)."
  type        = string
  # ARM64 (Graviton) is cheaper and builds natively on ARM workstations.
  # Building linux/amd64 under QEMU emulation crashes in the Rust toolchain step.
  default = "ARM64"

  validation {
    condition     = contains(["X86_64", "ARM64"], var.cpu_architecture)
    error_message = "cpu_architecture must be X86_64 or ARM64."
  }
}

variable "task_cpu" {
  description = "Fargate task CPU units."
  type        = number
  default     = 2048
}

variable "task_memory" {
  description = "Fargate task memory in MiB."
  type        = number
  default     = 4096
}

variable "task_ephemeral_storage_gb" {
  description = "Fargate ephemeral storage in GB (21-200)."
  type        = number
  default     = 50
}

variable "desired_count" {
  description = "Number of Paperclip tasks. Keep at 1: the instance keeps local state on EFS and runs one heartbeat scheduler."
  type        = number
  default     = 1
}

variable "deployment_exposure" {
  description = "PAPERCLIP_DEPLOYMENT_EXPOSURE. Keep `public`: `private` turns on the hostname allowlist guard, which rejects the ALB health checks (they use the task IP as Host)."
  type        = string
  default     = "public"

  validation {
    condition     = contains(["public", "private"], var.deployment_exposure)
    error_message = "deployment_exposure must be public or private."
  }
}

variable "disable_sign_up" {
  description = "Set PAPERCLIP_AUTH_DISABLE_SIGN_UP=true. Turn on after the first admin exists."
  type        = bool
  default     = false
}

variable "extra_environment" {
  description = "Additional plain (non-secret) environment variables for the container."
  type        = map(string)
  default     = {}
}

variable "app_secret_values" {
  description = <<-EOT
    Optional secret environment variables (for example ANTHROPIC_API_KEY,
    OPENAI_API_KEY, GITHUB_TOKEN). Each entry becomes a Secrets Manager secret
    injected into the container. Supply these from a git-ignored
    secrets.auto.tfvars file or TF_VAR_app_secret_values, never from a
    committed file.
  EOT
  type        = map(string)
  default     = {}
  sensitive   = true
}

variable "log_retention_days" {
  description = "CloudWatch log retention for the app container."
  type        = number
  default     = 30
}
