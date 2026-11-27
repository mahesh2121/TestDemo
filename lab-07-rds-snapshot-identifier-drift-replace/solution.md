# Solution: Protect RDS Lifecycle & Ignore Post-Creation Drift

## Root Cause
- `snapshot_identifier` is only used at initial creation; changing it later forces replacement.
- `auto_minor_version_upgrade = true` mutates `engine_version` outside Terraform.

## Production-Safe Solution (Implemented in `solution/`)
1. Add `lifecycle { prevent_destroy = true }` to block accidental DB deletion.
2. Add `ignore_changes = [snapshot_identifier, engine_version]` (or pin only major version `15` when auto minor upgrades are enabled).
3. Always set `deletion_protection = true` and `final_snapshot_identifier`.
