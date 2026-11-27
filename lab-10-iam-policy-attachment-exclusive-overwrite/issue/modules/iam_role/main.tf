resource "aws_iam_role" "this" {
  name = var.role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}

# ISSUE: Account-wide EXCLUSIVE attachment! Detaches AmazonSSMManagedInstanceCore
# from ALL other roles in the AWS account!
resource "aws_iam_policy_attachment" "ssm" {
  name       = "${var.role_name}-ssm-attach"
  roles      = [aws_iam_role.this.name]
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}
