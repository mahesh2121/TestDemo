output "association_ids" {
  value = { for k, a in aws_route_table_association.this : k => a.id }
}
