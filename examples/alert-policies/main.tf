# -----------------------------------------------------------------------------
# Example: Alert Policies
#
# This example shows the minimal setup to use the alert-policies module.
# It assumes a GCP Monitoring notification channel already exists and
# passes its ID to the module.
# -----------------------------------------------------------------------------

module "monitoring" {
  source = "git::https://github.com/nurdsoft/terraform-google-monitoring.git?ref=main"

  enable_alert_policies = true

  notification_channels = ["projects/my-project/notificationChannels/12345"]
  alert_services_regex  = "service-a|service-b|service-c"
}
