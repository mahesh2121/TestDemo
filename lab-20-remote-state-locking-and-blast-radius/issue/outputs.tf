output "monolith_network_vpc_id" {
  description = "Forwarded output vpc_id from module monolith_network"
  value       = module.monolith_network.vpc_id
}

output "monolith_app_sg_id" {
  description = "Forwarded output sg_id from module monolith_app"
  value       = module.monolith_app.sg_id
}
