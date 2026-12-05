variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "iam_users" {
  type    = list(string)
  default = ["alice", "bob", "charlie"]
}
