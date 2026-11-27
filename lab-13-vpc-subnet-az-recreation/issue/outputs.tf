output "vpc_subnet_ids" {
  description = "Forwarded output subnet_ids from module vpc"
  value       = module.vpc.subnet_ids
}
