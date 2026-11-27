variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "subnet_cidrs" {
  type = map(string)
  default = {
    private-a = "10.0.0.0/24"
    private-b = "10.0.1.0/24"
  }
}
