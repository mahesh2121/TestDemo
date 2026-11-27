# SOLUTION: name_prefix + create_before_destroy allows seamless SG replacement
resource "aws_security_group" "this" {
  name_prefix = "prod-web-sg-"
  description = var.description
  vpc_id      = var.vpc_id

  lifecycle {
    create_before_destroy = true
  }
}
