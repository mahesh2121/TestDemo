# Solution: Never Mix Inline and Standalone Security Group Rules

## Root Cause
AWS `aws_security_group` treats inline `ingress`/`egress` blocks as the authoritative full list of rules, overwriting any rules added by standalone rule resources.

## Production-Safe Solution (Implemented in `solution/`)
1. Remove all inline `ingress` and `egress` blocks from `aws_security_group` inside the module.
2. Manage every rule with standalone `aws_vpc_security_group_ingress_rule` and `aws_vpc_security_group_egress_rule` resources (the modern AWS provider v5+ resources).
3. Now multiple modules/teams can safely attach rules to the same Security Group with zero conflict.

## Full Solution Module Reference
- `solution/modules/sg/main.tf` — Production-safe module resource implementation
- `solution/modules/sg/variables.tf` — Module input variables
- `solution/modules/sg/outputs.tf` — Module outputs
- `solution/modules/sg/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
