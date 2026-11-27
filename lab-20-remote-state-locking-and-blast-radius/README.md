# Lab 20: Monolithic Unlocked State Causes State Corruption & Massive Blast Radius

## Real-World Production Scenario
A growing team keeps VPC, RDS, IAM, and Application resources in a single root module with local (or unlocked S3) state.
1. Two engineers run `terraform apply` at the same time -> **state corruption** and duplicate AWS resources.
2. A typo in an application variable triggers a plan across 400+ resources (including VPC & RDS), risking catastrophic blast radius and 15-minute plan times.

## Impact in Production
- Corrupted state files, concurrent apply races, and high blast radius.
