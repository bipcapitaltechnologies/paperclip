# Paperclip on AWS (Terraform)

This Terraform turns [`docs/deploy/aws-ecs.md`](../../docs/deploy/aws-ecs.md) into code. It deploys Paperclip to
**us-east-2** at **https://vespi.vespira.ai**. Only **38.88.11.34/32** can reach it.

```
38.88.11.34 ──► WAF (default BLOCK, allow IP set) ──► ALB :443 (ACM cert)  [public subnets]
                                                         │  SG: 443/80 from allowed CIDRs only
                                                         ▼
                                              ECS Fargate :3100           [app subnets, NAT egress]
                                                │                 │
                                     SG: 5432 from app only   SG: 2049 from app only
                                                ▼                 ▼
                                  RDS Postgres 17 db.t4g.micro   EFS (/paperclip)
                                  [db subnets, no internet route, not public, TLS forced]
```

| File | Contents |
| --- | --- |
| `network.tf` | VPC across 2 AZs with public, app and db subnet tiers, plus one NAT gateway |
| `security_groups.tf` | Rules that chain ALB → app → RDS/EFS |
| `rds.tf` | Postgres 17 on `db.t4g.micro`, the smallest RDS Postgres class. It uses 20 GB gp3 with autoscaling, is encrypted, keeps 7-day backups, forces SSL and has deletion protection |
| `storage.tf` | ECR repository and EFS for `PAPERCLIP_HOME` (with AWS Backup enabled) |
| `secrets.tf` | Secrets Manager entries for `DATABASE_URL`, `BETTER_AUTH_SECRET` and `PAPERCLIP_TOOL_ACTION_SIGNING_SECRET` (all generated), plus your optional API keys |
| `iam.tf` | ECS execution role and task role (the task role allows ECS Exec) |
| `edge.tf` | ACM certificate with DNS validation, ALB, Route 53 alias and WAF web ACL |
| `ecs.tf` | Cluster, task definition and service |
| `terraform.tfvars` | Values for the Vespi deployment |

## Prerequisites

- Terraform ≥ 1.6, AWS CLI v2, Docker, and the AWS CLI [Session Manager plugin](https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-install-plugin.html).
- AWS credentials for the target account (`aws sts get-caller-identity` works).
- The public hosted zone **`vespira.ai`** exists in Route 53 in this account. Terraform looks the zone up but does not create it.
- Optional: remote state. The state file holds the generated DB password and auth secrets. Store it in an encrypted, access-controlled S3 bucket; the backend block in `versions.tf` is commented out until you set one up.

## First deploy

```sh
cd infra/aws
cp secrets.auto.tfvars.example secrets.auto.tfvars   # add ANTHROPIC_API_KEY etc. (git-ignored)
terraform init

# 1. Create only the ECR repository so the image has somewhere to go.
terraform apply -target=aws_ecr_repository.app -target=aws_ecr_lifecycle_policy.app

# 2. Build and push the image (the self-hosted `production` Dockerfile target).
./deploy.sh

# 3. Create everything else. RDS and ACM validation take about 10–15 minutes.
terraform apply
```

**PowerShell users:** put quotes around each `-target`, or PowerShell splits it at the `.` and Terraform reports
"Too many command line arguments":

```powershell
terraform apply '-target=aws_ecr_repository.app' '-target=aws_ecr_lifecycle_policy.app'
.\deploy.ps1          # PowerShell version of deploy.sh
```

**CPU architecture:** the stack runs on ARM64 (Graviton) Fargate, and `deploy.ps1`/`deploy.sh` build `linux/arm64`.
The image builds natively on an ARM workstation. Building `linux/amd64` under QEMU emulation crashes in the Rust
toolchain step (`qemu: uncaught target signal 11`). To use x86 instead, build on an x86 host, set
`cpu_architecture = "X86_64"`, and set `CPU_ARCHITECTURE=X86_64` when you run the script.

Check that it works:

```sh
curl -sf https://vespi.vespira.ai/api/health     # from 38.88.11.34 → 200
aws logs tail /ecs/paperclip --since 10m --follow --region us-east-2
```

Requests from any other IP are refused. The security group drops the TCP connection, and the WAF would return 403.

## Create the first admin

`authenticated/public` deployments don't let a browser sign-up claim the instance. Create a one-time invite from
inside the task instead:

```sh
TASK=$(aws ecs list-tasks --region us-east-2 --cluster paperclip --service-name paperclip-server --query 'taskArns[0]' --output text)
aws ecs execute-command --region us-east-2 --cluster paperclip --task "$TASK" \
  --container paperclip-server --interactive --command "/bin/bash"
# Inside the container: the server is configured by env vars and has no
# config.json, but the CLI needs one. Write a throwaway one to /tmp rather than
# the instance path, which the server would read on its next boot. The CLI
# takes the database from the container's DATABASE_URL. /tmp is cleared when
# the task restarts.
cat > /tmp/bootstrap-config.json <<JSON
{"\$meta":{"version":1,"updatedAt":"$(date -u +%FT%TZ)","source":"configure"},
 "database":{"mode":"postgres"},"logging":{"mode":"file"},"telemetry":{"enabled":false},
 "server":{"deploymentMode":"authenticated","exposure":"public","bind":"lan","host":"0.0.0.0","port":3100},
 "auth":{"baseUrlMode":"explicit","publicBaseUrl":"$PAPERCLIP_PUBLIC_URL"}}
JSON
cd /app && node cli/node_modules/tsx/dist/cli.mjs cli/src/index.ts \
  auth bootstrap-ceo --config /tmp/bootstrap-config.json --base-url "$PAPERCLIP_PUBLIC_URL"
```

Open the invite URL and accept it. Then set `disable_sign_up = true` in `terraform.tfvars` and run `terraform apply`.

## Day-2

- **Deploy new code:** run `./deploy.sh`. It builds, pushes `:latest` and forces a new ECS deployment, and the circuit breaker rolls back if health checks fail.
- **Change the allowed IPs:** edit `allowed_cidrs` and run `terraform apply`. This updates both the WAF IP set and the ALB security group.
- **Rotate the API keys:** edit `secrets.auto.tfvars`, run `terraform apply`, then run `./deploy.sh` (or `aws ecs update-service --force-new-deployment`). Containers only read secrets when they start.
- **Back up:** RDS takes automated snapshots daily and keeps them 7 days, and AWS Backup covers EFS. Back up both together, because EFS holds the secrets master key.

## Cost (us-east-2, approx.)

| Item | Monthly |
| --- | --- |
| Fargate 2 vCPU / 4 GB, 24/7 | ~$72 |
| RDS db.t4g.micro + 20 GB gp3 | ~$14 |
| NAT gateway (1) | ~$33 + data |
| ALB | ~$18 |
| WAF (1 ACL, 1 rule) + requests | ~$6 |
| EFS, Secrets Manager, logs, ECR | ~$4 |

To spend less, lower `task_cpu` and `task_memory`, or scale the service to 0 when it's idle.

## Teardown

```sh
# Turn off RDS deletion protection first
terraform apply -var db_deletion_protection=false
terraform destroy
```

RDS writes a final snapshot called `paperclip-db-final`. ECR refuses to delete a repository that still has images, so
delete the images first. Secrets are scheduled for deletion with a 7-day recovery window.
