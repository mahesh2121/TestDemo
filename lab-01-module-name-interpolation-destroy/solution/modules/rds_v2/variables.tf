variable "org" {
  type = string
}

variable "env" {
  type = string
}

variable "app_name" {
  type = string
}

variable "identifier_override" {
  type        = string
  default     = null
  description = "Optional override to preserve legacy v1 naming during module upgrades."
}

variable "db_password" {
  type      = string
  sensitive = true
}
