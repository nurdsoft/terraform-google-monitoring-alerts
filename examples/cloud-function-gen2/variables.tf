variable "project_id" {
  description = "The GCP project ID to deploy resources into."
  type        = string
}

variable "region" {
  description = "The GCP region to deploy the Cloud Function and Storage Bucket."
  type        = string
}

variable "function_source_dir" {
  description = "The local directory path containing the Cloud Function source code."
  type        = string
}

variable "function_entry_point" {
  description = "The name of the function to execute when the Cloud Function is triggered."
  type        = string
}

variable "pubsub_topic_id" {
  description = "The fully-qualified Pub/Sub topic ID that triggers the Cloud Function."
  type        = string
}

variable "environment_variables" {
  description = "A map of environment variables to pass to the Cloud Function."
  type        = map(string)
  default     = {}
}

# ------------------------------------------------------------------------------
# Optional Overrides — all have sensible defaults in the module
# ------------------------------------------------------------------------------

variable "function_name" {
  description = "The name of the Cloud Function."
  type        = string
  default     = "pubsub-triggered-function"
}

variable "function_description" {
  description = "The description of the Cloud Function."
  type        = string
  default     = "Cloud Function triggered by Pub/Sub messages"
}

variable "function_runtime" {
  description = "The runtime environment for the Cloud Function."
  type        = string
  default     = "go125"
}

variable "function_bucket_name" {
  description = "The base name of the GCS bucket for function source."
  type        = string
  default     = "cloud-function-source"
}

variable "max_instance_count" {
  description = "The maximum number of function instances."
  type        = number
  default     = 3
}

variable "available_memory" {
  description = "The amount of memory available for the function."
  type        = string
  default     = "512Mi"
}

variable "timeout_seconds" {
  description = "The maximum execution time in seconds."
  type        = number
  default     = 60
}
