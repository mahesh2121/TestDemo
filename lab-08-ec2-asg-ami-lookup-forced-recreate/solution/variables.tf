variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "subnet_id" {
  type    = string
  default = "subnet-0123456789abcdef0"
}

variable "ami_id" {
  type        = string
  default     = "ami-0c101f26f147fa7fd"
  description = "Explicitly pinned AMI ID for controlled upgrades."
}
