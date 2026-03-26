output "function_id" {
  description = "The fully-qualified ID of the Cloud Function."
  value       = google_cloudfunctions2_function.this.id
}

output "function_name" {
  description = "The name of the Cloud Function."
  value       = google_cloudfunctions2_function.this.name
}

output "function_url" {
  description = "The URL of the Cloud Function service."
  value       = google_cloudfunctions2_function.this.service_config[0].uri
}

output "bucket_name" {
  description = "The name of the GCS bucket storing the function source code."
  value       = google_storage_bucket.function_bucket.name
}

output "bucket_url" {
  description = "The URL of the GCS bucket."
  value       = google_storage_bucket.function_bucket.url
}
