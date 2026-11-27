resource "aws_security_group" "app" {
  name_prefix = "prod-app-"
  vpc_id      = var.vpc_id

  lifecycle {
    create_before_destroy = true
  }
}
