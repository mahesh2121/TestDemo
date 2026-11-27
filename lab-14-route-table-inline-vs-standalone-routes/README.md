# Lab 14: `aws_route_table` Inline `route` Block Wipes Out Standalone Peering/TGW Routes

## Real-World Production Scenario
A VPC module defines an inline `route` block inside `aws_route_table` for the NAT Gateway (`0.0.0.0/0`).
A separate networking module adds a standalone `aws_route` for VPC Peering or Transit Gateway (`10.20.0.0/16`).
Every time the VPC module runs `terraform apply`, the inline `route` block **deletes the peering/TGW route**, severing cross-VPC production traffic!

## Impact in Production
- Sudden loss of connectivity between production VPCs / on-prem networks.
