# SOLUTION: for_each keys each IAM user by stable username.
resource "aws_iam_user" "this" {
  for_each = toset(var.users)
  name     = each.key
}

moved {
  from = aws_iam_user.this[0]
  to   = aws_iam_user.this["alice"]
}

moved {
  from = aws_iam_user.this[2]
  to   = aws_iam_user.this["charlie"]
}
