# Vespi deployment. Non-secret values only; API keys go in the git-ignored
# secrets.auto.tfvars (see secrets.auto.tfvars.example).

name       = "paperclip"
aws_region = "us-east-2"

hosted_zone_name = "vespira.ai"
domain_name      = "vespi.vespira.ai"

# 16.58.47.75 is this stack's own NAT gateway (aws_eip.nat). Agent runners run
# inside the VPC and call the public URL, so their traffic arrives from the NAT
# IP; without it every runner -> Paperclip API call times out.
#
# 160.79.104.0/21 and 153.61.208.0/20 are Anthropic's published outbound ranges
# (https://platform.claude.com/docs/en/api/ip-addresses), used when Claude calls
# Paperclip (MCP connector, Managed Agents, claude.ai connectors). They are
# shared by every Anthropic customer, so Paperclip auth remains the real gate.
allowed_cidrs = [
  "38.88.11.34/32",
  "16.58.47.75/32",
  "160.79.104.0/21",
  "153.61.208.0/20",
]

db_instance_class = "db.t4g.micro"

# Graviton Fargate. Matches the native linux/arm64 image deploy.ps1 builds on
# an ARM workstation (x86 builds under emulation crash in the Rust step).
cpu_architecture = "ARM64"

# After the first admin has accepted the bootstrap invite, set this to true and
# re-apply to stop new sign-ups.
disable_sign_up = false

# GitHub Actions deploy role (github_deploy.tf). Pushes to this branch build
# and roll out the app via .github/workflows/deploy-bip-capital.yml.
github_repository    = "bipcapitaltechnologies/paperclip"
github_deploy_branch = "bip-capital"

# This repo uses GitHub's immutable OIDC subject claims (owner/repo IDs).
# From: gh api repos/bipcapitaltechnologies/paperclip/actions/oidc/customization/sub
github_oidc_subject_prefix = "repo:bipcapitaltechnologies@73179084/paperclip@1483619600"

# The account already has the GitHub OIDC provider; reuse it.
create_github_oidc_provider = false
