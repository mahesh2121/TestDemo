# Solution: Layered Remote State with S3 Encryption + State Locking + SSM/Remote State Handoff

## Production-Safe Solution (Implemented in `solution/`)
1. Configure an encrypted S3 backend with state locking (`use_lockfile = true` in Terraform 1.10+ or `dynamodb_table` in earlier versions).
2. Split infrastructure into independent blast-radius layers (`network/`, `app/`).
3. Pass outputs between layers via `aws_ssm_parameter` (decoupled, least-privilege) or `terraform_remote_state` data source.
