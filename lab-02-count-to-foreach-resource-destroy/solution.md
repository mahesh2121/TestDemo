# Solution: Zero-Downtime `count` to `for_each` Migration with `moved` Blocks

## Root Cause
Changing a resource's addressing scheme from numeric indices (`[0]`) to map/set keys (`["orders"]`) changes its Terraform state address. Without state migration instructions, Terraform treats the old addresses as removed and the new addresses as brand-new resources.

## Production-Safe Solution (Implemented in `solution/`)
Use Terraform 1.1+ `moved` blocks inside the module (or root module) to map each old index to its new `for_each` key:

```hcl
moved {
  from = aws_sqs_queue.this[0]
  to   = aws_sqs_queue.this["orders"]
}

moved {
  from = aws_sqs_queue.this[1]
  to   = aws_sqs_queue.this["billing"]
}
```

## Verification
1. Run `terraform plan`.
2. Confirm Terraform reports `moved` actions with **`0 to add, 0 to change, 0 to destroy`**.
3. After all environments apply cleanly, you may remove the `moved` blocks in a subsequent PR.

## Full Solution Module Reference
- `solution/modules/sqs/main.tf` — Production-safe module resource implementation
- `solution/modules/sqs/variables.tf` — Module input variables
- `solution/modules/sqs/outputs.tf` — Module outputs
- `solution/modules/sqs/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
