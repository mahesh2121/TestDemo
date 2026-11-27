output "web_sg_security_group_id" {
  description = "Forwarded output security_group_id from module web_sg"
  value       = module.web_sg.security_group_id
}
