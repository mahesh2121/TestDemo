output "association_ids" {
  value = [for a in aws_route_table_association.this : a.id]
}
