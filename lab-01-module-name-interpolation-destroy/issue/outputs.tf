output "app_sg_security_group_id" {
  description = "Forwarded output security_group_id from module app_sg"
  value       = module.app_sg.security_group_id
}

output "app_sg_security_group_name" {
  description = "Forwarded output security_group_name from module app_sg"
  value       = module.app_sg.security_group_name
}
