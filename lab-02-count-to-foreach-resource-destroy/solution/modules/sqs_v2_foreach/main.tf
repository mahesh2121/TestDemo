resource "aws_sqs_queue" "this" {
  for_each = toset(var.queue_names)
  name     = "prod-${each.key}-queue"
}

# Zero-downtime state migration from count indices to for_each keys
moved {
  from = aws_sqs_queue.this[0]
  to   = aws_sqs_queue.this["orders"]
}

moved {
  from = aws_sqs_queue.this[1]
  to   = aws_sqs_queue.this["billing"]
}
