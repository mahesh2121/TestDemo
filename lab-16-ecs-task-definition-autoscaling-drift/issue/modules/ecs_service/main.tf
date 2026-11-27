# ISSUE: Every terraform apply resets desired_count to 2 and rolls back task_definition!
resource "aws_ecs_service" "this" {
  name            = "prod-api-service"
  cluster         = var.cluster_arn
  task_definition = var.task_definition_arn
  desired_count   = 2
  launch_type     = "FARGATE"
}
