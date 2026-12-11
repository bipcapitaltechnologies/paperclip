terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.70, < 7.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.6"
    }
  }

  # Terraform state holds the generated database password and auth secrets.
  # Keep it in an encrypted, access-controlled S3 bucket rather than on disk.
  # Create the bucket once, then uncomment and run `terraform init -migrate-state`.
  #
  # backend "s3" {
  #   bucket       = "vespira-terraform-state"
  #   key          = "paperclip/vespi/terraform.tfstate"
  #   region       = "us-east-2"
  #   encrypt      = true
  #   use_lockfile = true
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = merge(
      {
        Project   = "paperclip"
        Stack     = var.name
        ManagedBy = "terraform"
      },
      var.tags,
    )
  }
}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_caller_identity" "current" {}

locals {
  name       = var.name
  azs        = slice(data.aws_availability_zones.available.names, 0, 2)
  public_url = "https://${var.domain_name}"
}
