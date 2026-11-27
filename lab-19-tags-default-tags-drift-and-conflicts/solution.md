# Solution: Configure `ignore_tags` in Provider & Clean `merge()` in Modules

## Production-Safe Solution (Implemented in `solution/`)
1. Add `ignore_tags { key_prefixes = ["kubernetes.io/"] }` in the `provider "aws"` block so Terraform never strips externally managed tags.
2. In child modules, avoid re-declaring keys already managed by `default_tags`, and use `merge(var.tags, { Name = var.name })` cleanly.

## Full Solution Module Reference
- `solution/modules/vpc/main.tf` — Production-safe module resource implementation
- `solution/modules/vpc/variables.tf` — Module input variables
- `solution/modules/vpc/outputs.tf` — Module outputs
- `solution/modules/vpc/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
