# Root module outputs
# Aggregates outputs from submodules

# ---------------------------------------------------------------------------
# Alert Policies
# ---------------------------------------------------------------------------

output "alert_policy_ids" {
  description = "Map of alert policy keys to their GCP resource IDs. Empty map if alert policies are disabled."
  value       = var.enable_alert_policies ? module.alert_policies[0].alert_policy_ids : {}
}

output "alert_policy_names" {
  description = "Map of alert policy keys to their GCP resource names. Empty map if alert policies are disabled."
  value       = var.enable_alert_policies ? module.alert_policies[0].alert_policy_names : {}
}
