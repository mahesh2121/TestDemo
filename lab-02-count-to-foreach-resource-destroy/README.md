# Lab 02: Refactoring a Module from `count` to `for_each` Destroys All Resources

## Real-World Production Scenario
A module originally created AWS SQS queues (or S3 buckets / EC2 instances) using `count = length(var.queue_names)`.
Later, an engineer refactors the module to use `for_each = toset(var.queue_names)` to follow best practices.
Because Terraform tracks `count` resources by integer index (`[0]`, `[1]`) and `for_each` resources by string key (`["orders"]`, `["billing"]`), Terraform plans to **destroy every existing queue** and recreate them!

## Impact in Production
- In-flight SQS messages are permanently lost.
- Downstream services lose queue connectivity during recreation.

## Plan Output in `issue/`
```text
- module.queues.aws_sqs_queue.this[0] will be destroyed
- module.queues.aws_sqs_queue.this[1] will be destroyed
+ module.queues.aws_sqs_queue.this["orders"] will be created
+ module.queues.aws_sqs_queue.this["billing"] will be created
```
