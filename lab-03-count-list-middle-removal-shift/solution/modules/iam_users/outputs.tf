output "user_arns" {
  value = { for k, u in aws_iam_user.this : k => u.arn }
}
