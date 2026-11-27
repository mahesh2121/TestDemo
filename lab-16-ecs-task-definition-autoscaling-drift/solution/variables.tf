variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "cluster_arn" {
  type    = string
  default = "arn:aws:ecs:us-east-1:123456789012:cluster/prod"
}

variable "task_definition_arn" {
  type    = string
  default = "arn:aws:ecs:us-east-1:123456789012:task-definition/api:1"
}
