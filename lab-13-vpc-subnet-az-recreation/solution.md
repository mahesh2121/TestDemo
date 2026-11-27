# Solution: Explicit Static Subnet Map Pinning CIDR and AZ

## Production-Safe Solution (Implemented in `solution/`)
Pass an explicit `map(object({ cidr = string, az = string }))` to the VPC module and iterate with `for_each`.
Subnets are permanently bound to their key, CIDR, and AZ regardless of what `data.aws_availability_zones` returns.

## Full Solution Module Reference
- `solution/modules/vpc/main.tf` — Production-safe module resource implementation
- `solution/modules/vpc/variables.tf` — Module input variables
- `solution/modules/vpc/outputs.tf` — Module outputs
- `solution/modules/vpc/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
