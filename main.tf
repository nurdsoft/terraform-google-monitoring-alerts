# Root module - orchestrates submodules
# Currently supports: alert-policies, pubsub
# Future: log-metrics, cloud-function

module "pubsub" {
  source = "./modules/pubsub-topic"
  count  = var.enable_pubsub ? 1 : 0

  project_id                        = var.project_id
  topic_name                        = var.topic_name
  message_retention_duration        = var.message_retention_duration
  notification_channel_display_name = var.notification_channel_display_name
  monitoring_publisher_role         = var.monitoring_publisher_role
}

module "alert_policies" {
  source = "./modules/alert-policies"
  count  = var.enable_alert_policies ? 1 : 0

  notification_channels           = var.notification_channels
  alert_services_regex            = var.alert_services_regex
  high_request_alert_display_name = var.high_request_alert_display_name
  error_alert_display_name        = var.error_alert_display_name
  cpu_alert_display_name          = var.cpu_alert_display_name
  disk_alert_display_name         = var.disk_alert_display_name
  high_request_threshold          = var.high_request_threshold
  high_request_duration           = var.high_request_duration
  error_threshold                 = var.error_threshold
  error_duration                  = var.error_duration
  cpu_threshold                   = var.cpu_threshold
  cpu_duration                    = var.cpu_duration
  disk_threshold                  = var.disk_threshold
  disk_duration                   = var.disk_duration
}
