# Version B (v2.0.0) changed interpolation to "${var.env}-${var.app_name}-${var.suffix}-sg"
# Because `name` is ForceNew on aws_security_group, this forces DESTROY + RECREATE!
resource "aws_security_group" "this" {
  name        = "${var.env}-${var.app_name}-${var.suffix}-sg"
  description = "Application security group"
}
