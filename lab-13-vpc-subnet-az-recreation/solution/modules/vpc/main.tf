resource "aws_vpc" "this" {
  cidr_block = var.vpc_cidr
}

# SOLUTION: Explicit static map with for_each — immune to AZ list shifts
resource "aws_subnet" "private" {
  for_each          = var.private_subnets
  vpc_id            = aws_vpc.this.id
  cidr_block        = each.value.cidr
  availability_zone = each.value.az

  tags = {
    Name = each.key
  }
}
