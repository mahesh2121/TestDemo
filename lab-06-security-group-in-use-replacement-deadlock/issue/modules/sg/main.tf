# ISSUE: Static `name` + no `create_before_destroy` causes DependencyViolation
# when `description` changes on an attached Security Group.
resource "aws_security_group" "this" {
  name        = "prod-web-sg"
  description = var.description
  vpc_id      = var.vpc_id
}
