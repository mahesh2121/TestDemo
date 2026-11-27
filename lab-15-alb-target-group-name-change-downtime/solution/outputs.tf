output "app_tg_target_group_arn" {
  description = "Forwarded output target_group_arn from module app_tg"
  value       = module.app_tg.target_group_arn
}
