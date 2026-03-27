# 1. Create a Storage Bucket to hold your zipped Go code
resource "google_storage_bucket" "function_bucket" {
  name                        = "${var.function_bucket_name}-${var.project_id}"
  location                    = var.region
  project                     = var.project_id
  uniform_bucket_level_access = true

  # Lifecycle rule to clean up old function archives and prevent unbounded storage growth
  lifecycle_rule {
    action {
      type = "Delete"
    }
    condition {
      age            = var.bucket_lifecycle_age_days
      matches_prefix = ["function-"]
    }
  }
}

# 2. Zip your Go folder automatically
data "archive_file" "function_zip" {
  type        = "zip"
  source_dir  = var.function_source_dir
  output_path = "${path.module}/function.zip"
}

# 3. Upload the zipped code to the bucket
resource "google_storage_bucket_object" "function_archive" {
  name   = "function-${data.archive_file.function_zip.output_md5}.zip"
  bucket = google_storage_bucket.function_bucket.name
  source = data.archive_file.function_zip.output_path
}

# 4. Deploy the Gen 2 Cloud Function
resource "google_cloudfunctions2_function" "this" {
  name        = var.function_name
  location    = var.region
  project     = var.project_id
  description = var.function_description

  build_config {
    runtime     = var.function_runtime
    entry_point = var.function_entry_point

    source {
      storage_source {
        bucket = google_storage_bucket.function_bucket.name
        object = google_storage_bucket_object.function_archive.name
      }
    }
  }

  service_config {
    max_instance_count    = var.max_instance_count
    available_memory      = var.available_memory
    timeout_seconds       = var.timeout_seconds
    environment_variables = var.environment_variables
  }

  event_trigger {
    event_type   = var.event_trigger_type
    pubsub_topic = var.pubsub_topic_id
    retry_policy = var.retry_policy
  }
}
