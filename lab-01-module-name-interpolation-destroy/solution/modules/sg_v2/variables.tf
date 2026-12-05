variable "env" {
  type = string
}

variable "app_name" {
  type = string
}

variable "suffix" {
  type = string
}

variable "name_override" {
  type        = string
  default     = null
  description = "Optional override to preserve legacy v1 naming (e.g. prod-app-001-sg) during module upgrades."
}
