output "rds_endpoint" {
  description = "Forwarded output endpoint from module rds"
  value       = module.rds.endpoint
}
