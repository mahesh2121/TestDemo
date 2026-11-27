output "logs_bucket_bucket_id" {
  description = "Forwarded output bucket_id from module logs_bucket"
  value       = module.logs_bucket.bucket_id
}
