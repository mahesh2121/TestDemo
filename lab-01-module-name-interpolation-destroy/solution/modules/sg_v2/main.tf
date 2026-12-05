locals {
  sg_name = coalesce(
    var.name_override,
    "sg-${var.env}-${var.app_name}-${var.suffix}"
  )
}

resource "aws_security_group" "this" {
  name        = local.sg_name
  description = "Application security group"

  lifecycle {
    create_before_destroy = true
  }
}
