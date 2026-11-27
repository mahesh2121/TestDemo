output "app_kms_key_arn" {
  description = "Forwarded output key_arn from module app_kms"
  value       = module.app_kms.key_arn
}
