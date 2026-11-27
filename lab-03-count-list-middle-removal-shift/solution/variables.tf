variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "iam_users" {
  type    = set(string)
  default = ["alice", "charlie"]
}
