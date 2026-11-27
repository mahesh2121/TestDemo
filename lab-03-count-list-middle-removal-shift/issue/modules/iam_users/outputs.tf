output "user_arns" {
  value = aws_iam_user.this[*].arn
}
