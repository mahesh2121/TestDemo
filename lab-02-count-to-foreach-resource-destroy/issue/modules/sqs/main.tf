# ISSUE: Switched from `count = length(var.queue_names)` to `for_each`
# without `moved` blocks. Terraform will destroy [0], [1] and recreate them!
resource "aws_sqs_queue" "this" {
  for_each = toset(var.queue_names)
  name     = "prod-${each.key}-queue"
}
