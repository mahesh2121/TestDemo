# SOLUTION: Empty aws_route_table + standalone aws_route resources
resource "aws_route_table" "private" {
  vpc_id = var.vpc_id
}

resource "aws_route" "nat_default" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.nat_gateway_id
}
