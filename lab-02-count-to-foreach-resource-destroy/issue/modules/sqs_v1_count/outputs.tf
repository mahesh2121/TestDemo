output "queue_urls" {
  value = { for idx, q in aws_sqs_queue.this : var.queue_names[idx] => q.url }
}
