variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "vpc_id" {
  type    = string
  default = "vpc-0123456789abcdef0"
}

variable "nat_gateway_id" {
  type    = string
  default = "nat-0123456789abcdef0"
}

variable "peering_connection_id" {
  type    = string
  default = "pcx-0123456789abcdef0"
}
