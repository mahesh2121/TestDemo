variable "org" {
  type = string
}

variable "env" {
  type = string
}

variable "app_name" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}
