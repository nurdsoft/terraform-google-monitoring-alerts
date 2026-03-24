# ------------------------------------------------------------------------------
# Feature Flags
# ------------------------------------------------------------------------------

variable "enable_alert_policies" {
  description = "Set to true to deploy GCP Monitoring alert policies."
  type        = bool
  default     = true
}

# ------------------------------------------------------------------------------
# Alert Policies – Shared
# ------------------------------------------------------------------------------

variable "notification_channels" {
  description = <<-EOT
    Identifies the notification channels to which notifications should be sent when incidents are opened or closed or when new violations occur on an already opened incident. Each element of this array corresponds to the name field in each of the NotificationChannel objects that are returned from the notificationChannels.list method. The syntax of the entries in this field is projects/[PROJECT_ID]/notificationChannels/[CHANNEL_ID]
  EOT
  type        = list(string)
}

variable "alert_services_regex" {
  description = "Regex pattern used to match Cloud Run service names for request-rate and error-log alerts (e.g. \"service-a|service-b\")."
  type        = string
}

# ------------------------------------------------------------------------------
# Alert Policy 1 – Cloud Run High Request Rate
# ------------------------------------------------------------------------------

variable "high_request_alert_display_name" {
  description = "Display name for the Cloud Run high request rate alert policy."
  type        = string
  default     = "Cloud Run - High Request Rate Alert"
}

variable "high_request_threshold" {
  description = "Request rate threshold in requests per second. Alert fires when this value is exceeded."
  type        = number
  default     = 10
}

variable "high_request_duration" {
  description = "Duration the request rate must remain above the threshold before the alert fires (e.g. \"60s\")."
  type        = string
  default     = "60s"
}

# ------------------------------------------------------------------------------
# Alert Policy 2 – Cloud Run Error Logs
# ------------------------------------------------------------------------------

variable "error_alert_display_name" {
  description = "Display name for the Cloud Run error log spike alert policy."
  type        = string
  default     = "Cloud Run - Error Log Spike Alert"
}

variable "error_threshold" {
  description = "Number of ERROR log entries that must be exceeded before the alert fires."
  type        = number
  default     = 1
}

variable "error_duration" {
  description = "Duration the error count must remain above the threshold before the alert fires (e.g. \"0s\")."
  type        = string
  default     = "0s"
}

# ------------------------------------------------------------------------------
# Alert Policy 3 – Cloud SQL CPU Utilization
# ------------------------------------------------------------------------------

variable "cpu_alert_display_name" {
  description = "Display name for the Cloud SQL CPU utilization alert policy."
  type        = string
  default     = "Cloud SQL - High CPU Utilization Alert"
}

variable "cpu_threshold" {
  description = "CPU utilization threshold as a decimal fraction (0.0–1.0). Default is 0.75 (75%)."
  type        = number
  default     = 0.75
}

variable "cpu_duration" {
  description = "Duration the CPU utilization must remain above the threshold before the alert fires (e.g. \"0s\")."
  type        = string
  default     = "0s"
}

# ------------------------------------------------------------------------------
# Alert Policy 4 – Cloud SQL Disk Utilization
# ------------------------------------------------------------------------------

variable "disk_alert_display_name" {
  description = "Display name for the Cloud SQL disk utilization alert policy."
  type        = string
  default     = "Cloud SQL - High Disk Utilization Alert"
}

variable "disk_threshold" {
  description = "Disk utilization threshold as a decimal fraction (0.0–1.0). Default is 0.50 (50%)."
  type        = number
  default     = 0.50
}

variable "disk_duration" {
  description = "Duration the disk utilization must remain above the threshold before the alert fires (e.g. \"0s\")."
  type        = string
  default     = "0s"
}
