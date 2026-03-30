# -----------------------------------------------------------------------------
# Example: Log-Based Metric
#
# This example shows how to create a log-based metric that counts ERROR logs
# from Cloud Run services.
# -----------------------------------------------------------------------------
module "monitoring" {
  source = "git::https://github.com/nurdsoft/terraform-google-monitoring.git?ref=0.1.0"
  enable_log_metric = true
  project_id        = var.project_id
  metric_name       = var.metric_name
  metric_filter     = var.metric_filter
  metric_labels     = var.metric_labels
  label_extractors  = var.label_extractors
}
