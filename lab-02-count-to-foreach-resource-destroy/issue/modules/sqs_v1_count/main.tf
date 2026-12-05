# Step 1 (Initial): Uses count -> state addresses are [0] and [1]
resource "aws_sqs_queue" "this" {
  count = length(var.queue_names)
  name  = "prod-${var.queue_names[count.index]}-queue"
}
