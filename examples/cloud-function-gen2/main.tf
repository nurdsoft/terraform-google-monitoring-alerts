# -----------------------------------------------------------------------------
# Example: Cloud Function Gen 2
#
# This example shows the minimal setup to use the cloud-function-gen2 module.
# It assumes a Pub/Sub topic already exists and passes its ID to the module.
# -----------------------------------------------------------------------------
module "monitoring" {
  source = "git::https://github.com/nurdsoft/terraform-google-monitoring.git?ref=0.1.0"
  enable_cloud_function = true
  project_id            = var.project_id
  region                = var.region
  function_source_dir   = var.function_source_dir
  function_entry_point  = var.function_entry_point
  pubsub_topic_id       = var.pubsub_topic_id
  environment_variables = var.environment_variables
}
