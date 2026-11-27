# Solution: Configure `ignore_tags` in Provider & Clean `merge()` in Modules

## Production-Safe Solution (Implemented in `solution/`)
1. Add `ignore_tags { key_prefixes = ["kubernetes.io/"] }` in the `provider "aws"` block so Terraform never strips externally managed tags.
2. In child modules, avoid re-declaring keys already managed by `default_tags`, and use `merge(var.tags, { Name = var.name })` cleanly.
