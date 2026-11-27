variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "env" {
  type    = string
  default = "prod"
}

variable "org" {
  type    = string
  default = "acme"
}

variable "app_name" {
  type    = string
  default = "orders"
}

variable "db_password" {
  type      = string
  sensitive = true
}
