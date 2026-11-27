# SOLUTION: Ignore runtime attributes owned by AutoScaling & CI/CD
resource "aws_ecs_service" "this" {
  name            = "prod-api-service"
  cluster         = var.cluster_arn
  task_definition = var.task_definition_arn
  desired_count   = 2
  launch_type     = "FARGATE"

  lifecycle {
    ignore_changes = [
      desired_count,
      task_definition,
    ]
  }
}
