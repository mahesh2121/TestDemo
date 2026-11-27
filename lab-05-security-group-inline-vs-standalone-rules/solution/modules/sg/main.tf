# SOLUTION: No inline ingress/egress blocks
resource "aws_security_group" "this" {
  name        = "prod-app-sg"
  description = "Application security group"
  vpc_id      = var.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "https" {
  security_group_id = aws_security_group.this.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}
