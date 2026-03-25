# -----------------------------------------------------------------------------
# Example: Pub/Sub Topic
# This example shows the minimal setup to use the pubsub-topic module.
# It creates a Pub/Sub topic, a GCP Monitoring notification channel pointing
# to that topic, and the required IAM binding so GCP Monitoring can publish
# alert messages to the topic.
# -----------------------------------------------------------------------------
module "monitoring" {
  source = "git::https://github.com/nurdsoft/terraform-google-monitoring.git?ref=main"
  enable_pubsub = true
  project_id = var.project_id
  topic_name = var.topic_name
}
