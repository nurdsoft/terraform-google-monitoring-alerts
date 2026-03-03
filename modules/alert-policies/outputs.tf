output "alert_policy_ids" {
  description = "IDs of all created alert policies."
  value = [
    google_monitoring_alert_policy.cloud_run_high_traffic.id,
    google_monitoring_alert_policy.cloud_run_error_alert.id,
    google_monitoring_alert_policy.cloud_sql_cpu_alert.id,
    google_monitoring_alert_policy.cloud_sql_disk_alert.id
  ]
}
