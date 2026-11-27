# Lab 04: Refactoring Root Resources Into a Child Module Destroys Production Infra

## Real-World Production Scenario
A team starts with an `aws_s3_bucket` defined directly in `main.tf`. As the codebase grows, they extract it into a reusable child module `./modules/s3_bucket`.
Without state migration, Terraform sees `aws_s3_bucket.app_logs` deleted and `module.logs_bucket.aws_s3_bucket.this` created, attempting to destroy the production logs bucket.

## Impact in Production
- Permanent loss of audit/application logs or `BucketNotEmpty` apply failure.
- Broken CI/CD pipelines.
