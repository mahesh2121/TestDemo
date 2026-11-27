output "app_vpc_vpc_id" {
  description = "Forwarded output vpc_id from module app_vpc"
  value       = module.app_vpc.vpc_id
}
