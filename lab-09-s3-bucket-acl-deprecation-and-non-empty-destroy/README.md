# Lab 09: S3 Module `AccessControlListNotSupported` After AWS Default Ownership Change

## Real-World Production Scenario
Since April 2023, AWS S3 enables **BucketOwnerEnforced** (ACLs disabled) by default on all new buckets.
Legacy Terraform S3 modules that still create `aws_s3_bucket_acl` without configuring `aws_s3_bucket_ownership_controls` fail in production with:
```text
Error: creating S3 Bucket ACL: AccessControlListNotSupported: The bucket does not allow ACLs
```

## Impact in Production
- New environment provisioning fails immediately.
- Upgrading the AWS provider from v3/v4 to v5 breaks legacy S3 modules.
