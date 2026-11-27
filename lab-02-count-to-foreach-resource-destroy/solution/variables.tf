variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "queue_names" {
  type    = list(string)
  default = ["orders", "billing"]
}
