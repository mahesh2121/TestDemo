# Solution: Zero-Downtime `count` to `for_each` Migration with `moved` Blocks

## Root Cause
Changing a resource's addressing scheme from numeric indices (`[0]`) to map/set keys (`["orders"]`) changes its Terraform state address. Without state migration instructions, Terraform treats the old addresses as removed and the new addresses as brand-new resources.

## Production-Safe Solution (Implemented in `solution/`)
Use Terraform 1.1+ `moved` blocks inside the module to map each old index to its new `for_each` key:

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
1. Run `terraform plan -var-file="terraform.tfvars.example"`.
2. Confirm Terraform reports `moved` actions with **`0 to add, 0 to change, 0 to destroy`**.
3. After all environments apply cleanly, you may remove the `moved` blocks in a subsequent PR.

## Full Solution Module Reference
- `issue/modules/sqs_v1_count/` — Initial `count`-based module (Step 1)
- `issue/modules/sqs_v2_foreach/` — Problematic `for_each` module without `moved` blocks (Step 2)
- `solution/modules/sqs_v2_foreach/main.tf` — Production-safe `for_each` module with `moved` blocks (Step 3)
- `solution/modules/sqs_v2_foreach/variables.tf` — Module input variables
- `solution/modules/sqs_v2_foreach/outputs.tf` — Module outputs
- `solution/modules/sqs_v2_foreach/versions.tf` — Terraform & AWS provider version constraints
- `solution/main.tf`, `solution/variables.tf`, `solution/outputs.tf` — Root module wiring the full solution
