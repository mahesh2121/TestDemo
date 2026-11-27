# SOLUTION: name_prefix (<= 6 chars) + create_before_destroy
resource "aws_lb_target_group" "this" {
  name_prefix = "api-"
  port        = var.app_port
  protocol    = "HTTP"
  vpc_id      = var.vpc_id

  lifecycle {
    create_before_destroy = true
  }
}
