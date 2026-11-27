output "app_role_role_arn" {
  description = "Forwarded output role_arn from module app_role"
  value       = module.app_role.role_arn
}
