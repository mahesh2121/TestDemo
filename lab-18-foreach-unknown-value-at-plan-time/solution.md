# Solution: Key `for_each` by Static Map Keys, Not Computed AWS IDs

## Root Cause
Terraform requires `for_each` **keys** to be known at plan time, whereas `for_each` **values** can be unknown (computed at apply time).

## Production-Safe Solution (Implemented in `solution/`)
Have `module.vpc` output a **map** keyed by static subnet names (`{ "private-a" = aws_subnet.this["private-a"].id }`), and pass that map into `module.route_assoc`.
Now `for_each` keys are known at plan time, so single-pass `terraform apply` succeeds cleanly!

## Full Solution Module Reference
- `solution/modules/rt_assoc/main.tf` — Production-safe module resource implementation
- `solution/modules/rt_assoc/variables.tf` — Module input variables
- `solution/modules/rt_assoc/outputs.tf` — Module outputs
- `solution/modules/rt_assoc/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
