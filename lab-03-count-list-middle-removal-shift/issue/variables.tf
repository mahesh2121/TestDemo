variable "aws_region" {
  type    = string
  default = "us-east-1"
}

# Originally ["alice", "bob", "charlie"]. Removing "bob" shifts "charlie" from [2] -> [1]!
variable "iam_users" {
  type    = list(string)
  default = ["alice", "charlie"]
}
