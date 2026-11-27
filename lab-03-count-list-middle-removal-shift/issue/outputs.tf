output "iam_users_user_arns" {
  description = "Forwarded output user_arns from module iam_users"
  value       = module.iam_users.user_arns
}
