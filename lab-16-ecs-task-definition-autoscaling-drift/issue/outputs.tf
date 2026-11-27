output "ecs_service_service_name" {
  description = "Forwarded output service_name from module ecs_service"
  value       = module.ecs_service.service_name
}
