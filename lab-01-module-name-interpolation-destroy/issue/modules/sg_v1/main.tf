# Version A (v1.0.0) naming convention: "${var.env}-app-${var.suffix}-sg"
resource "aws_security_group" "this" {
  name        = "${var.env}-app-${var.suffix}-sg"
  description = "Application security group"
}
