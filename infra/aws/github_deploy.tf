# Lets GitHub Actions deploy this stack without long-lived AWS keys.
#
# GitHub signs a short-lived OIDC token for each workflow run; this role trusts
# only tokens issued for pushes to var.github_deploy_branch in
# var.github_repository. The role can push to this stack's ECR repository and
# roll this stack's ECS service, nothing else.
#
# Used by .github/workflows/deploy-bip-capital.yml. After `terraform apply`,
# store the `github_deploy_role_arn` output as the AWS_DEPLOY_ROLE_ARN
# repository variable in GitHub.

variable "github_repository" {
  description = "GitHub repository (owner/name) allowed to deploy this stack. Empty disables the deploy role."
  type        = string
  default     = ""
}

variable "github_deploy_branch" {
  description = "Branch whose pushes may deploy this stack."
  type        = string
  default     = "bip-capital"
}

variable "create_github_oidc_provider" {
  description = "Create the account-wide GitHub OIDC provider. Set false if the account already has one."
  type        = bool
  default     = true
}

variable "github_oidc_subject_prefix" {
  description = <<-EOT
    Subject prefix GitHub puts in this repository's OIDC tokens. Leave empty for
    the classic "repo:<owner>/<name>" form. Repositories with immutable subject
    claims use "repo:<owner>@<owner-id>/<name>@<repo-id>"; read the exact value
    with `gh api repos/<owner>/<name>/actions/oidc/customization/sub`
    (sub_claim_prefix).
  EOT
  type        = string
  default     = ""
}

locals {
  github_deploy_enabled = var.github_repository != ""
  github_oidc_url       = "token.actions.githubusercontent.com"
  github_subject_prefix = var.github_oidc_subject_prefix != "" ? var.github_oidc_subject_prefix : "repo:${var.github_repository}"
}

resource "aws_iam_openid_connect_provider" "github" {
  count = local.github_deploy_enabled && var.create_github_oidc_provider ? 1 : 0

  url            = "https://${local.github_oidc_url}"
  client_id_list = ["sts.amazonaws.com"]
}

data "aws_iam_openid_connect_provider" "github" {
  count = local.github_deploy_enabled && !var.create_github_oidc_provider ? 1 : 0
  url   = "https://${local.github_oidc_url}"
}

locals {
  github_oidc_provider_arn = !local.github_deploy_enabled ? null : (
    var.create_github_oidc_provider
    ? aws_iam_openid_connect_provider.github[0].arn
    : data.aws_iam_openid_connect_provider.github[0].arn
  )
}

data "aws_iam_policy_document" "github_deploy_assume" {
  count = local.github_deploy_enabled ? 1 : 0

  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [local.github_oidc_provider_arn]
    }

    condition {
      test     = "StringEquals"
      variable = "${local.github_oidc_url}:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "${local.github_oidc_url}:sub"
      values   = ["${local.github_subject_prefix}:ref:refs/heads/${var.github_deploy_branch}"]
    }
  }
}

resource "aws_iam_role" "github_deploy" {
  count              = local.github_deploy_enabled ? 1 : 0
  name               = "${local.name}-github-deploy"
  assume_role_policy = data.aws_iam_policy_document.github_deploy_assume[0].json
}

data "aws_iam_policy_document" "github_deploy" {
  count = local.github_deploy_enabled ? 1 : 0

  statement {
    sid       = "EcrLogin"
    actions   = ["ecr:GetAuthorizationToken"]
    resources = ["*"]
  }

  statement {
    sid = "EcrPush"
    actions = [
      "ecr:BatchCheckLayerAvailability",
      "ecr:BatchGetImage",
      "ecr:CompleteLayerUpload",
      "ecr:DescribeImages",
      "ecr:GetDownloadUrlForLayer",
      "ecr:InitiateLayerUpload",
      "ecr:PutImage",
      "ecr:UploadLayerPart",
    ]
    resources = [aws_ecr_repository.app.arn]
  }

  statement {
    sid       = "EcsRollout"
    actions   = ["ecs:DescribeServices", "ecs:UpdateService"]
    resources = [aws_ecs_service.app.arn]
  }
}

resource "aws_iam_role_policy" "github_deploy" {
  count  = local.github_deploy_enabled ? 1 : 0
  name   = "deploy-paperclip"
  role   = aws_iam_role.github_deploy[0].id
  policy = data.aws_iam_policy_document.github_deploy[0].json
}

output "github_deploy_role_arn" {
  description = "Set as the AWS_DEPLOY_ROLE_ARN repository variable in GitHub."
  value       = local.github_deploy_enabled ? aws_iam_role.github_deploy[0].arn : null
}
