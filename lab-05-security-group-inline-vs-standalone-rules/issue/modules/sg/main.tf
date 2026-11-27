# ISSUE: Inline ingress block will delete any standalone rules on every apply!
resource "aws_security_group" "this" {
  name        = "prod-app-sg"
  description = "Application security group"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
