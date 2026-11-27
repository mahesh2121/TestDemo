# Lab 05: Security Group Inline `ingress`/`egress` vs Standalone Rules Perpetual Drift

## Real-World Production Scenario
A shared Security Group module defines an inline `ingress` block for HTTPS (port 443).
Another team attaches an additional standalone `aws_vpc_security_group_ingress_rule` (or `aws_security_group_rule`) for port 8443 to that same Security Group.
On every `terraform apply`, the inline `ingress` block **wipes out** the standalone rule, and then the standalone rule re-adds itself on the next run — causing intermittent production network outages!

## Impact in Production
- Flapping firewall rules and dropped production traffic on every Terraform run.
- Endless non-empty `terraform plan` diffs.
