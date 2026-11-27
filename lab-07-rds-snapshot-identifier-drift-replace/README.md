# Lab 07: RDS `snapshot_identifier` & Minor Version Auto-Upgrade Causes DB Replacement

## Real-World Production Scenario
An RDS PostgreSQL instance was restored from a snapshot (`snapshot_identifier = "prod-db-snap-2026-01"`) and has `auto_minor_version_upgrade = true`.
1. AWS automatically upgrades PostgreSQL from `15.4` to `15.6` during a maintenance window.
2. Someone later clears `snapshot_identifier` or changes it to a newer snapshot, or runs `terraform apply` with `engine_version = "15.4"`.
Terraform either tries to **downgrade** (fails) or **destroy and recreate** the production database because `snapshot_identifier` is ForceNew! Additionally, `skip_final_snapshot = false` without `final_snapshot_identifier` fails on any replacement.

## Impact in Production
- Catastrophic database replacement or failed production applies.
