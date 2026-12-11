#!/usr/bin/env bash
# Build the Paperclip image, push it to the ECR repository Terraform created,
# and roll the ECS service onto it.
#
# Usage (from anywhere):  infra/aws/deploy.sh [image-tag]
# Default tag: latest. If you pass another tag, also set image_tag in
# terraform.tfvars and re-apply so the task definition points at it.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
repo_root="$(cd "$here/../.." && pwd)"
tag="${1:-latest}"

# Set TERRAFORM=/c/path/to/terraform.exe if Git Bash can't find it on PATH.
TERRAFORM="${TERRAFORM:-terraform}"
command -v "$TERRAFORM" >/dev/null || { echo "terraform not found; set TERRAFORM=/path/to/terraform.exe or use deploy.ps1" >&2; exit 1; }
tf() { "$TERRAFORM" -chdir="$here" output -raw "$1"; }

# Outputs that depend only on variables may be absent after the first,
# ECR-only targeted apply, so fall back to the stack defaults.
region="$(tf aws_region 2>/dev/null || echo "${AWS_REGION:-us-east-2}")"
repo_url="$(tf ecr_repository_url)"
registry="${repo_url%%/*}"
arch="${CPU_ARCHITECTURE:-$(tf cpu_architecture 2>/dev/null || echo ARM64)}"

case "$arch" in
  X86_64) platform="linux/amd64" ;;
  ARM64)  platform="linux/arm64" ;;
  *) echo "unknown cpu_architecture: $arch" >&2; exit 1 ;;
esac

echo "==> Logging in to $registry"
aws ecr get-login-password --region "$region" \
  | docker login --username AWS --password-stdin "$registry"

echo "==> Building $repo_url:$tag for $platform (target: production)"
docker build \
  --platform "$platform" \
  --target production \
  --build-arg PAPERCLIP_BUILD_COMMIT="$(git -C "$repo_root" rev-parse HEAD 2>/dev/null || true)" \
  -t "$repo_url:$tag" \
  "$repo_root"

echo "==> Pushing"
docker push "$repo_url:$tag"

# The service exists only after the full `terraform apply`.
if service="$(tf ecs_service_name 2>/dev/null)" && [ -n "$service" ] \
  && cluster="$(tf ecs_cluster_name 2>/dev/null)"; then
  echo "==> Rolling $cluster/$service"
  aws ecs update-service --region "$region" --cluster "$cluster" \
    --service "$service" --force-new-deployment >/dev/null
  echo "Deployment started. Watch with:"
  echo "  aws ecs wait services-stable --region $region --cluster $cluster --services $service"
else
  echo "==> Image pushed. Run 'terraform apply' to create the ECS service."
fi
