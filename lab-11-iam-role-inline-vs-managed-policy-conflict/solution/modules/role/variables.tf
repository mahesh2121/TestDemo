variable "role_name" {
  type = string
}

variable "managed_policy_arns" {
  type    = set(string)
  default = []
}
