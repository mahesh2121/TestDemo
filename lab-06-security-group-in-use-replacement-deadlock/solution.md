# Solution: `name_prefix` + `lifecycle { create_before_destroy = true }`

## Root Cause
1. Default destroy-before-create cannot delete a Security Group still attached to an ENI/EC2/ALB.
2. Static `name` prevents creating the replacement Security Group while the old one still exists.

## Production-Safe Solution (Implemented in `solution/`)
1. Replace `name = "prod-web-sg"` with `name_prefix = "prod-web-sg-"` so AWS generates a unique suffix for the new Security Group.
2. Add `lifecycle { create_before_destroy = true }` so Terraform creates the new SG, attaches it to the EC2/ALB/RDS, and only then deletes the old SG.

## Full Solution Module Reference
- `solution/modules/sg/main.tf` — Production-safe module resource implementation
- `solution/modules/sg/variables.tf` — Module input variables
- `solution/modules/sg/outputs.tf` — Module outputs
- `solution/modules/sg/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
