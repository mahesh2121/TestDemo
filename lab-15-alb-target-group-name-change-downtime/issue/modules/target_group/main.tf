# ISSUE: Static `name` + no create_before_destroy fails with ResourceInUse
# when app_port changes while attached to an ALB listener!
resource "aws_lb_target_group" "this" {
  name     = "prod-api-tg"
  port     = var.app_port
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}
