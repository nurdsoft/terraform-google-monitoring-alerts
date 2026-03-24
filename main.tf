# Root module - orchestrates submodules
# Currently supports: alert-policies
# Future: notification-channels, log-metrics, pubsub-topics, alert-functions

module "alert_policies" {
  source = "./modules/alert-policies"
  count  = var.enable_alert_policies ? 1 : 0

  notification_channels            = var.notification_channels
  alert_services_regex             = var.alert_services_regex
  high_request_alert_display_name  = var.high_request_alert_display_name
  error_alert_display_name         = var.error_alert_display_name
  cpu_alert_display_name           = var.cpu_alert_display_name
  disk_alert_display_name          = var.disk_alert_display_name
  high_request_threshold           = var.high_request_threshold
  high_request_duration            = var.high_request_duration
  error_threshold                  = var.error_threshold
  error_duration                   = var.error_duration
  cpu_threshold                    = var.cpu_threshold
  cpu_duration                     = var.cpu_duration
  disk_threshold                   = var.disk_threshold
  disk_duration                    = var.disk_duration
}
