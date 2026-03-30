# terraform-google-monitoring

A Terraform module for provisioning GCP Monitoring alert policies and related infrastructure.

This module follows a **hybrid architecture** — a root module acts as the single entry point with feature flags, while each component lives as an independently callable submodule under `modules/`.

---

## Assumptions

The project assumes the following:

- A basic understanding of [Git](https://git-scm.com/).
- Git version `>= 2.33.0`.
- An existing GCP IAM user or role with access to create/update/delete resources defined in [main.tf](https://github.com/nurdsoft/terraform-google-monitoring/blob/main/main.tf).
- [GCloud CLI](https://cloud.google.com/sdk/docs/install) `>= 465.0.0`.
- A basic understanding of [Terraform](https://www.terraform.io/).
- Terraform version `>= 1.3.0`.
- (Optional - for local testing) A basic understanding of [Make](https://www.gnu.org/software/make/manual/make.html#Introduction).
  - Make version `>= GNU Make 3.81`.
  - **Important Note**: This project includes a [Makefile](https://github.com/nurdsoft/terraform-google-monitoring/blob/main/Makefile) to speed up local development in Terraform. The `make` targets act as a wrapper around Terraform commands. As such, `make` has only been tested/verified on **Linux/Mac OS**. Though, it is possible to [install make using Chocolatey](https://community.chocolatey.org/packages/make), we **do not** guarantee this approach as it has not been tested/verified. You may use the commands in the [Makefile](https://github.com/nurdsoft/terraform-google-monitoring/blob/main/Makefile) as a guide to run each Terraform command locally on Windows.

---

## Test

**Important Note**: This project includes a [Makefile](https://github.com/nurdsoft/terraform-google-monitoring/blob/main/Makefile) to speed up local development in Terraform. The `make` targets act as a wrapper around Terraform commands. As such, `make` has only been tested/verified on **Linux/Mac OS**. Though, it is possible to [install make using Chocolatey](https://community.chocolatey.org/packages/make), we **do not** guarantee this approach as it has not been tested/verified. You may use the commands in the [Makefile](https://github.com/nurdsoft/terraform-google-monitoring/blob/main/Makefile) as a guide to run each Terraform command locally on Windows.

```sh
gcloud init # https://cloud.google.com/docs/authentication/gcloud
gcloud auth application-default login
make plan
make apply
make destroy
```

---

## Contributions

Contributions are always welcome. As such, this project uses the `main` branch as the source of truth to track changes.

**Step 1**. Clone this project.

```sh
# Using SSH
$ git clone git@github.com:nurdsoft/terraform-google-monitoring.git

# Using HTTPS
$ git clone https://github.com/nurdsoft/terraform-google-monitoring.git
```

**Step 2**. Checkout a feature branch: `git checkout -b feature/abc`.

**Step 3**. Validate the change/s locally by executing the steps defined under [Test](#test).

**Step 4**. If testing is successful, commit and push the new change/s to the remote.

```sh
$ git add file1 file2 ...

$ git commit -m "Adding some change"

$ git push --set-upstream origin feature/abc
```

**Step 5**. Once pushed, create a [PR](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/creating-a-pull-request) and assign it to a member for review.

- **Important Note**: It can be helpful to attach the `terraform plan` output in the PR.

**Step 6**. A team member reviews/approves/merges the change/s.

**Step 7**. Once merged, deploy the required changes as needed.

**Step 8**. Once deployed, verify that the changes have been deployed.

- If possible, please add a `plan` output using the feature branch so the member reviewing the PR has better visibility into the changes.

---

## Architecture

```
terraform-google-monitoring/
├── main.tf              # Root: orchestrates submodules via enable_* flags
├── variables.tf         # Root: all input variables
├── outputs.tf           # Root: aggregated outputs
├── versions.tf          # Root: Terraform + provider version constraints
│
└── modules/
    ├── alert-policies/      # Submodule: GCP Monitoring alert policies
    ├── pubsub-topic/        # Submodule: Pub/Sub topic + notification channel + IAM
    ├── cloud-function-gen2/ # Submodule: Cloud Function Gen 2 with Pub/Sub trigger
    └── log-metric/          # Submodule: Log-based metrics for custom monitoring
```

---

## Usage

### Pattern 1 — Root Module (Recommended)

Use this when you want a single source to manage all monitoring components. Turn features on or off with feature flags.

```hcl
module "monitoring" {
  source = "git::https://github.com/nurdsoft/terraform-google-monitoring.git?ref=main"

  # Pub/Sub Topic + Notification Channel
  enable_pubsub = true
  project_id    = "my-project"
  topic_name    = "monitoring-alerts"

  # Alert Policies
  enable_alert_policies = true
  notification_channels = ["projects/my-project/notificationChannels/12345"]
  alert_services_regex  = "service-a|service-b|service-c"
}
```

### Pattern 2 — Submodule Directly

Use this when you only need a specific component.

```hcl
# Pub/Sub Topic only
module "pubsub" {
  source = "git::https://github.com/nurdsoft/terraform-google-monitoring.git//modules/pubsub-topic?ref=main"

  project_id = "my-project"
  topic_name = "monitoring-alerts"
}

# Alert Policies only
module "alert_policies" {
  source = "git::https://github.com/nurdsoft/terraform-google-monitoring.git//modules/alert-policies?ref=main"

  notification_channels = ["projects/my-project/notificationChannels/12345"]
  alert_services_regex  = "service-a|service-b|service-c"
}

# Cloud Function Gen 2 only
module "cloud_function" {
  source = "git::https://github.com/nurdsoft/terraform-google-monitoring.git//modules/cloud-function-gen2?ref=main"

  project_id           = "my-project"
  region               = "us-central1"
  function_name        = "slack-alert-formatter"
  function_source_dir  = "../../functions/alertformatter"
  function_entry_point = "FormatAlert"
  pubsub_topic_id      = "projects/my-project/topics/monitoring-alerts"

  environment_variables = {
    SLACK_WEBHOOK_URL = var.slack_webhook_url
  }
}

# Log Metric only
module "log_metric" {
  source = "git::https://github.com/nurdsoft/terraform-google-monitoring.git//modules/log-metric?ref=main"

  project_id  = "my-project"
  metric_name = "custom_error_count"
  filter      = "resource.type=\"cloud_run_revision\" AND severity>=ERROR"
  metric_kind = "DELTA"
  value_type  = "INT64"

  labels = [
    {
      key         = "service_name"
      value_type  = "STRING"
      description = "Cloud Run service name"
    }
  ]

  label_extractors = {
    service_name = "EXTRACT(resource.labels.service_name)"
  }
}
```

---

## Examples

| Example | Description |
|---|---|
| [alert-policies](./examples/alert-policies) | Minimal setup using the root module with alert policies enabled |
| [pubsub-topic](./examples/pubsub-topic) | Minimal setup using the root module to create a Pub/Sub topic and notification channel |
| [cloud-function-gen2](./examples/cloud-function-gen2) | Deploy a Cloud Function Gen 2 triggered by Pub/Sub messages |
| [log-metric](./examples/log-metric) | Create a log-based metric for custom monitoring and alerting |

---

## Submodules

| Module | Description |
|---|---|
| [alert-policies](./modules/alert-policies) | Creates GCP Monitoring alert policies for Cloud Run and Cloud SQL |
| [pubsub-topic](./modules/pubsub-topic) | Creates a Pub/Sub topic, a GCP Monitoring notification channel, and the IAM binding required for GCP Monitoring to publish alerts |
| [cloud-function-gen2](./modules/cloud-function-gen2) | Deploys a Cloud Function Gen 2 triggered by Pub/Sub messages with automatic source code packaging and deployment |
| [log-metric](./modules/log-metric) | Creates log-based metrics from Cloud Logging filters for custom monitoring and alerting |

---

## Alert Policies

The `alert-policies` submodule provisions the following 4 alert policies out of the box:

| # | Name | Resource | Condition | Severity | Default Threshold |
|---|------|----------|-----------|----------|-------------------|
| 1 | High Request Rate | Cloud Run | Request rate exceeds threshold | WARNING | 10 req/s for 60s |
| 2 | Error Log Spike | Cloud Run | ERROR log count exceeds threshold | ERROR | > 1 in 60s |
| 3 | CPU Utilization | Cloud SQL | CPU utilization exceeds threshold | WARNING | > 75% |
| 4 | Disk Utilization | Cloud SQL | Disk utilization exceeds threshold | WARNING | > 50% |

---

## Pub/Sub Topic

The `pubsub-topic` submodule provisions the following resources:

| Resource | Description |
|---|---|
| `google_pubsub_topic` | The Pub/Sub topic that receives alert payloads from GCP Monitoring |
| `google_monitoring_notification_channel` | A GCP Monitoring notification channel of type `pubsub` pointing to the topic |
| `google_pubsub_topic_iam_member` | Grants `roles/pubsub.publisher` to the GCP Monitoring service account so it can publish alerts to the topic |

---

## Requirements

| Name | Version |
|---|---|
| terraform | >= 1.3 |
| google | >= 5.0 |

---

## Providers

| Name | Version |
|---|---|
| [google](https://registry.terraform.io/providers/hashicorp/google/latest) | >= 5.0 |

---

## Inputs

### Feature Flags

| Name | Description | Type | Default | Required |
|---|---|---|---|---|
| `enable_pubsub` | Set to true to deploy the Pub/Sub topic and GCP Monitoring notification channel | `bool` | `false` | no |
| `enable_alert_policies` | Set to true to deploy GCP Monitoring alert policies | `bool` | `true` | no |
| `enable_cloud_function` | Set to true to deploy the Cloud Function Gen 2 | `bool` | `false` | no |
| `enable_log_metric` | Set to true to deploy the log-based metric | `bool` | `false` | no |

### Pub/Sub Topic

| Name | Description | Type | Default | Required |
|---|---|---|---|---|
| `project_id` | The GCP project ID. Required when `enable_pubsub` is true | `string` | `null` | yes (if pubsub enabled) |
| `topic_name` | The name of the Pub/Sub topic that receives GCP Monitoring alert notifications | `string` | `"monitoring-alerts"` | no |
| `message_retention_duration` | How long to retain unacknowledged messages in the topic (e.g. `"86400s"` for 1 day) | `string` | `"86400s"` | no |
| `notification_channel_display_name` | Display name for the GCP Monitoring notification channel | `string` | `"Monitoring Alerts Pub/Sub Channel"` | no |
| `monitoring_publisher_role` | The IAM role granted to the GCP Monitoring service account to publish to the topic | `string` | `"roles/pubsub.publisher"` | no |

### Alert Policies — Shared

| Name | Description | Type | Default | Required |
|---|---|---|---|---|
| `notification_channels` | List of fully-qualified GCP Monitoring notification channel resource IDs to attach to all alert policies (e.g. `projects/my-project/notificationChannels/12345`) | `list(string)` | `[]` | yes (if alert policies enabled) |
| `alert_services_regex` | Regex pattern used to match Cloud Run service names (e.g. `service-a\|service-b`) | `string` | `""` | yes (if alert policies enabled) |

### Alert Policies — Cloud Run High Request Rate

| Name | Description | Type | Default | Required |
|---|---|---|---|---|
| `high_request_alert_display_name` | Display name for the Cloud Run high request rate alert policy | `string` | `"Cloud Run - High Request Rate Alert"` | no |
| `high_request_threshold` | Request rate threshold in requests per second | `number` | `10` | no |
| `high_request_duration` | Duration the request rate must remain above the threshold before the alert fires | `string` | `"60s"` | no |

### Alert Policies — Cloud Run Error Logs

| Name | Description | Type | Default | Required |
|---|---|---|---|---|
| `error_alert_display_name` | Display name for the Cloud Run error log spike alert policy | `string` | `"Cloud Run - Error Log Spike Alert"` | no |
| `error_threshold` | Number of ERROR log entries that must be exceeded before the alert fires | `number` | `1` | no |
| `error_duration` | Duration the error count must remain above the threshold before the alert fires | `string` | `"0s"` | no |

### Alert Policies — Cloud SQL CPU Utilization

| Name | Description | Type | Default | Required |
|---|---|---|---|---|
| `cpu_alert_display_name` | Display name for the Cloud SQL CPU utilization alert policy | `string` | `"Cloud SQL - High CPU Utilization Alert"` | no |
| `cpu_threshold` | CPU utilization threshold as a decimal fraction (0.0–1.0). Default is 0.75 (75%) | `number` | `0.75` | no |
| `cpu_duration` | Duration the CPU utilization must remain above the threshold before the alert fires | `string` | `"0s"` | no |

### Alert Policies — Cloud SQL Disk Utilization

| Name | Description | Type | Default | Required |
|---|---|---|---|---|
| `disk_alert_display_name` | Display name for the Cloud SQL disk utilization alert policy | `string` | `"Cloud SQL - High Disk Utilization Alert"` | no |
| `disk_threshold` | Disk utilization threshold as a decimal fraction (0.0–1.0). Default is 0.50 (50%) | `number` | `0.50` | no |
| `disk_duration` | Duration the disk utilization must remain above the threshold before the alert fires | `string` | `"0s"` | no |

### Log Metric

| Name | Description | Type | Default | Required |
|---|---|---|---|---|
| `metric_name` | The name of the log-based metric. Required when `enable_log_metric` is true | `string` | `null` | yes (if log metric enabled) |
| `metric_filter` | The filter to apply when extracting logs for the metric. Required when `enable_log_metric` is true | `string` | `null` | yes (if log metric enabled) |
| `metric_bucket_name` | The log bucket name. If not provided, uses the default _Default bucket | `string` | `null` | no |
| `metric_description` | A description of the log-based metric | `string` | `null` | no |
| `metric_kind` | The kind of measurement (DELTA, GAUGE, or CUMULATIVE) | `string` | `"DELTA"` | no |
| `metric_value_type` | The type of data (INT64, DOUBLE, BOOL, STRING, or DISTRIBUTION) | `string` | `"INT64"` | no |
| `metric_unit` | The unit of measurement | `string` | `null` | no |
| `metric_display_name` | The display name for the metric descriptor | `string` | `null` | no |
| `metric_labels` | List of labels for the metric descriptor | `list(object)` | `[]` | no |
| `metric_label_extractors` | Map of label keys to extraction expressions | `map(string)` | `{}` | no |
| `metric_bucket_options` | Bucket options for DISTRIBUTION metrics | `object` | `null` | no |
| `wait_for_metric` | Whether to wait after creating the metric before proceeding | `bool` | `false` | no |
| `wait_duration` | How long to wait after creating the metric (e.g. '60s') | `string` | `"60s"` | no |

---

## Outputs

### Pub/Sub Topic

| Name | Description |
|---|---|
| `topic_id` | The fully-qualified ID of the Pub/Sub topic. Empty string if pubsub is disabled |
| `topic_name` | The short name of the Pub/Sub topic. Empty string if pubsub is disabled |
| `notification_channel_id` | The fully-qualified ID of the GCP Monitoring notification channel. Empty string if pubsub is disabled |
| `notification_channel_name` | The resource name of the GCP Monitoring notification channel. Pass this as `notification_channels` to the alert-policies module. Empty string if pubsub is disabled |

### Alert Policies

| Name | Description |
|---|---|
| `alert_policy_ids` | Map of alert policy keys to their GCP resource IDs. Empty map if alert policies are disabled |
| `alert_policy_names` | Map of alert policy keys to their GCP resource names. Empty map if alert policies are disabled |

### Cloud Function Gen 2

| Name | Description |
|---|---|
| `function_id` | The fully-qualified ID of the Cloud Function. Empty string if cloud function is disabled |
| `function_name` | The name of the Cloud Function. Empty string if cloud function is disabled |
| `function_url` | The URL of the Cloud Function service. Empty string if cloud function is disabled |
| `bucket_name` | The name of the GCS bucket storing the function source code. Empty string if cloud function is disabled |
| `bucket_url` | The URL of the GCS bucket. Empty string if cloud function is disabled |

### Log Metric

| Name | Description |
|---|---|
| `metric_id` | The fully-qualified ID of the log-based metric. Empty string if log metric is disabled |
| `metric_name` | The name of the log-based metric. Empty string if log metric is disabled |
| `metric_descriptor_type` | The metric descriptor type. Empty string if log metric is disabled |

#### Alert Policy Output Keys

| Key | Alert Policy |
|---|---|
| `cloud_run_high_traffic` | Cloud Run High Request Rate |
| `cloud_run_error_alert` | Cloud Run Error Log Spike |
| `cloud_sql_cpu_alert` | Cloud SQL CPU Utilization |
| `cloud_sql_disk_alert` | Cloud SQL Disk Utilization |

---

## Authors

Module is maintained by [Nurdsoft](https://github.com/nurdsoft).

---

## License

Apache 2 Licensed. See [LICENSE](https://github.com/nurdsoft/terraform-google-monitoring/blob/main/LICENSE) for full details.