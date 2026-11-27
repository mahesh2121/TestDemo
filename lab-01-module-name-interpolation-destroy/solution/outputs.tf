output "orders_db_db_identifier" {
  description = "Forwarded output db_identifier from module orders_db"
  value       = module.orders_db.db_identifier
}

output "payments_db_db_identifier" {
  description = "Forwarded output db_identifier from module payments_db"
  value       = module.payments_db.db_identifier
}
