# Solution: Key `for_each` by Static Map Keys, Not Computed AWS IDs

## Root Cause
Terraform requires `for_each` **keys** to be known at plan time, whereas `for_each` **values** can be unknown (computed at apply time).

## Production-Safe Solution (Implemented in `solution/`)
Have `module.vpc` output a **map** keyed by static subnet names (`{ "private-a" = aws_subnet.this["private-a"].id }`), and pass that map into `module.route_assoc`.
Now `for_each` keys are known at plan time, so single-pass `terraform apply` succeeds cleanly!
