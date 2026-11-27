variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "app_role_arn" {
  type    = string
  default = "arn:aws:iam::123456789012:role/prod-app-role"
}
