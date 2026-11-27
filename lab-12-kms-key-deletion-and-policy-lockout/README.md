# Lab 12: KMS Key Policy Lockout & Unprotected Key Deletion

## Real-World Production Scenario
A security engineer creates a KMS module with a custom key policy that only grants `kms:Encrypt`/`kms:Decrypt` to an application role, omitting the AWS account root principal (`arn:aws:iam::<account-id>:root`).
1. AWS either rejects the policy with `MalformedPolicyDocumentException: The new key policy will not allow you to update the key policy in the future`, OR if applied via an admin role that is later deleted, the KMS key becomes **permanently unmanageable** (only AWS Support can recover it).
2. Without `prevent_destroy = true` and a 30-day `deletion_window_in_days`, an accidental destroy schedules permanent loss of all encrypted RDS/S3/EBS data.

## Impact in Production
- Unmanageable KMS keys or permanent cryptographic data loss.
