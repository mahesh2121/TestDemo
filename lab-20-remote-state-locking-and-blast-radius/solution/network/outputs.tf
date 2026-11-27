output "network_vpc_id" {
  description = "Forwarded output vpc_id from module network"
  value       = module.network.vpc_id
}
