# ISSUE: Hardcodes conflicting Environment tag value
resource "aws_vpc" "this" {
  cidr_block = var.cidr_block

  tags = {
    Name        = "prod-vpc"
    Environment = "production"
  }
}
