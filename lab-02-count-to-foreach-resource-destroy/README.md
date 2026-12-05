# Lab 02: Refactoring a Module from `count` to `for_each` Destroys All Resources

## Real-World Production Scenario
A module originally created AWS SQS queues using `count = length(var.queue_names)` (`sqs_v1_count`).
Later, an engineer refactors the module to use `for_each = toset(var.queue_names)` (`sqs_v2_foreach`) to follow best practices.
Because Terraform tracks `count` resources by integer index (`[0]`, `[1]`) and `for_each` resources by string key (`["orders"]`, `["billing"]`), Terraform plans to **destroy every existing queue** and recreate them!

## Impact in Production
- In-flight SQS messages are permanently lost.
- Downstream services lose queue connectivity during recreation.

## How to Reproduce (See `issue/`)
1. Apply with `source = "./modules/sqs_v1_count"` in `issue/main.tf` (creates `[0]` and `[1]`).
2. Switch to `source = "./modules/sqs_v2_foreach"` and run `terraform plan -var-file="terraform.tfvars.example"`:
```text
- module.queues.aws_sqs_queue.this[0] will be destroyed
- module.queues.aws_sqs_queue.this[1] will be destroyed
+ module.queues.aws_sqs_queue.this["orders"] will be created
+ module.queues.aws_sqs_queue.this["billing"] will be created

Plan: 2 to add, 0 to change, 2 to destroy.
```
3. Now switch to `source = "../solution/modules/sqs_v2_foreach"` (which includes `moved` blocks) -> **`0 to add, 0 to change, 0 to destroy`** (2 moved)!
