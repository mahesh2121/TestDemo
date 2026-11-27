# ISSUE: count ties each IAM user to its list index.
resource "aws_iam_user" "this" {
  count = length(var.users)
  name  = var.users[count.index]
}
