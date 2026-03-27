output "function_id" {
  description = "The fully-qualified ID of the Cloud Function."
  value       = module.monitoring.function_id
}

output "function_name" {
  description = "The name of the Cloud Function."
  value       = module.monitoring.function_name
}

output "function_url" {
  description = "The URL of the Cloud Function service."
  value       = module.monitoring.function_url
}

output "bucket_name" {
  description = "The name of the GCS bucket storing the function source code."
  value       = module.monitoring.bucket_name
}

output "bucket_url" {
  description = "The URL of the GCS bucket."
  value       = module.monitoring.bucket_url
}
