variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "env" {
  type    = string
  default = "prod"
}

variable "app_name" {
  type    = string
  default = "orders"
}

variable "suffix" {
  type    = string
  default = "001"
}
