# Build the Paperclip image, push it to the ECR repository Terraform created,
# and roll the ECS service onto it. PowerShell equivalent of deploy.sh.
#
# Usage (from anywhere):  .\infra\aws\deploy.ps1 [-Tag latest]
# If you pass another tag, also set image_tag in terraform.tfvars and re-apply
# so the task definition points at it.
param([string]$Tag = "latest")

$ErrorActionPreference = "Stop"
$here = $PSScriptRoot
$repoRoot = (Resolve-Path (Join-Path $here "..\..")).Path

function Get-TfOutput([string]$Name, [string]$Default = $null) {
  $value = & terraform "-chdir=$here" output -raw $Name 2>$null
  if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($value)) {
    if ($null -ne $Default) { return $Default }
    throw "terraform output '$Name' is missing. Run the ECR targeted apply first."
  }
  return $value.Trim()
}

function Invoke-Checked([scriptblock]$Command, [string]$What) {
  & $Command
  if ($LASTEXITCODE -ne 0) { throw "$What failed (exit $LASTEXITCODE)" }
}

# Outputs that depend only on variables may be absent after the first,
# ECR-only targeted apply, so fall back to the stack defaults.
$region   = Get-TfOutput "aws_region" $(if ($env:AWS_REGION) { $env:AWS_REGION } else { "us-east-2" })
$repoUrl  = Get-TfOutput "ecr_repository_url"
$registry = $repoUrl.Split("/")[0]
$arch     = if ($env:CPU_ARCHITECTURE) { $env:CPU_ARCHITECTURE } else { Get-TfOutput "cpu_architecture" "ARM64" }

$platform = switch ($arch) {
  "X86_64" { "linux/amd64" }
  "ARM64"  { "linux/arm64" }
  default  { throw "unknown cpu_architecture: $arch" }
}

Write-Host "==> Logging in to $registry"
$password = aws ecr get-login-password --region $region
if ($LASTEXITCODE -ne 0) { throw "aws ecr get-login-password failed" }
Invoke-Checked { $password | docker login --username AWS --password-stdin $registry } "docker login"

$commit = (& git -C $repoRoot rev-parse HEAD 2>$null)
Write-Host "==> Building ${repoUrl}:$Tag for $platform (target: production)"
Invoke-Checked {
  docker build --platform $platform --target production `
    --build-arg "PAPERCLIP_BUILD_COMMIT=$commit" `
    -t "${repoUrl}:$Tag" $repoRoot
} "docker build"

Write-Host "==> Pushing"
Invoke-Checked { docker push "${repoUrl}:$Tag" } "docker push"

# The service exists only after the full `terraform apply`.
$service = Get-TfOutput "ecs_service_name" ""
$cluster = Get-TfOutput "ecs_cluster_name" ""
if ($service -and $cluster) {
  Write-Host "==> Rolling $cluster/$service"
  Invoke-Checked {
    aws ecs update-service --region $region --cluster $cluster --service $service --force-new-deployment | Out-Null
  } "aws ecs update-service"
  Write-Host "Deployment started. Watch with:"
  Write-Host "  aws ecs wait services-stable --region $region --cluster $cluster --services $service"
} else {
  Write-Host "==> Image pushed. Run 'terraform apply' to create the ECS service."
}
