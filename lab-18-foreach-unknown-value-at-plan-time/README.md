# Lab 18: `Invalid for_each argument` When Passing Newly Created Subnet IDs Between Modules

## Real-World Production Scenario
In a fresh environment (e.g., spinning up a new DR or staging region), `module.vpc` creates subnets and outputs a list of `subnet_ids`.
`module.route_assoc` tries to iterate with `for_each = toset(var.subnet_ids)`.
`terraform plan` immediately crashes with:
```text
Error: Invalid for_each argument
The "for_each" set includes values derived from resource attributes that cannot be determined until apply.
```

## Impact in Production
- Greenfield / DR region provisioning fails completely without ugly `-target` hacks.
