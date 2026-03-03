# Alert Policy 1: Trigger when request rate > 10 req/sec for 60 seconds.
resource "google_monitoring_alert_policy" "cloud_run_high_traffic" {
  display_name = var.high_request_alert_display_name
  combiner     = "OR"
  severity     = "WARNING"

  conditions {
    display_name = "Cloud Run - Request Rate"

    condition_threshold {
      filter = "resource.type=\"cloud_run_revision\" AND metric.type=\"run.googleapis.com/request_count\" AND resource.labels.service_name=monitoring.regex.full_match(\"${var.alert_services_regex}\")"

      comparison      = "COMPARISON_GT"
      threshold_value = var.high_request_threshold
      duration        = var.high_request_duration

      aggregations {
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_RATE"
      }
    }
  }

  notification_channels = var.notification_channels
}

# Alert Policy 2: Trigger when more than 1 ERROR log occurs within 60 seconds.
resource "google_monitoring_alert_policy" "cloud_run_error_alert" {
  display_name = var.error_alert_display_name
  combiner     = "OR"
  severity     = "ERROR"

  conditions {
    display_name = "Cloud Run - Error Logs"

    condition_threshold {
      filter = "resource.type=\"logging_bucket\" AND metric.type=\"logging.googleapis.com/user/ago_services_error_count\""

      comparison      = "COMPARISON_GT"
      threshold_value = var.error_threshold
      duration        = var.error_duration

      aggregations {
        alignment_period     = "60s"
        per_series_aligner   = "ALIGN_COUNT"
        cross_series_reducer = "REDUCE_SUM"
        group_by_fields      = ["metric.label.service_name"]
      }
    }
  }

  notification_channels = var.notification_channels
}

# Alert Policy 3: Trigger when CPU Utilization is more than 75%
resource "google_monitoring_alert_policy" "cloud_sql_cpu_alert" {
  display_name = var.cpu_alert_display_name
  combiner     = "OR"
  severity     = "WARNING"

  conditions {
    display_name = "Cloud SQL Database - CPU utilization"

    condition_threshold {
      filter          = "resource.type=\"cloudsql_database\" AND metric.type=\"cloudsql.googleapis.com/database/cpu/utilization\""
      comparison      = "COMPARISON_GT"
      threshold_value = var.cpu_threshold
      duration        = var.cpu_duration

      aggregations {
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_MEAN"
        group_by_fields    = ["resource.labels.database_id"]
      }
    }
  }

  notification_channels = var.notification_channels
}

# Alert Policy 4: Trigger when Disk Utilization is more than 50%
resource "google_monitoring_alert_policy" "cloud_sql_disk_alert" {
  display_name = var.disk_alert_display_name
  combiner     = "OR"
  severity     = "WARNING"

  conditions {
    display_name = "Disk utilization > 50%"

    condition_threshold {
      filter          = "resource.type=\"cloudsql_database\" AND metric.type=\"cloudsql.googleapis.com/database/disk/utilization\""
      comparison      = "COMPARISON_GT"
      threshold_value = var.disk_threshold
      duration        = var.disk_duration

      aggregations {
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_MEAN"
        group_by_fields    = ["resource.labels.database_id"]
      }
    }
  }

  notification_channels = var.notification_channels
}
