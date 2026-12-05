# Version B (v2.0.0) changed interpolation to "sg-${var.env}-${var.app_name}-${var.suffix}"
# Because `name` is ForceNew on aws_security_group, this forces DESTROY + RECREATE!
resource "aws_security_group" "this" {
  name        = "sg-${var.env}-${var.app_name}-${var.suffix}"
  description = "Application security group"
}
