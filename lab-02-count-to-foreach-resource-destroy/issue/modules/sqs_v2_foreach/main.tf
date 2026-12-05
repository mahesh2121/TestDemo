# Step 2 (Issue): Switched from count to for_each WITHOUT moved blocks.
# Terraform will DESTROY [0], [1] and RECREATE ["orders"], ["billing"]!
resource "aws_sqs_queue" "this" {
  for_each = toset(var.queue_names)
  name     = "prod-${each.key}-queue"
}
