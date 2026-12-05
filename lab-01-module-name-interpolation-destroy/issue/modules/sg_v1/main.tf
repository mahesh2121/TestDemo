# Version A (v1.0.0) naming convention: "sg-${var.env}-${var.suffix}"
resource "aws_security_group" "this" {
  name        = "sg-${var.env}-${var.suffix}"
  description = "Application security group"
}
