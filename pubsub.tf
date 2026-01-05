provider "google" {
  project = var.project_id
  region = var.region
  zone = var.zone
  credentials = file(var.credentials)
}

terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.0"
    }
  }
}

resource "google_storage_bucket" "object_storage" {
  name     = "glass-ally-479415-object-storage"
  location = var.region 
    force_destroy = true
}

resource "google_pubsub_topic" "message_topic" {
  name = "message-topic"
 }

resource "google_pubsub_subscription" "message_subscription" {
  name = "message-subscription"
  topic = google_pubsub_topic.message_topic.name
}

resource "google_pubsub_topic_iam_member" "gcs_publisher" {
  count  = var.service_account_email != "" ? 1 : 0
  topic  = google_pubsub_topic.message_topic.name
  role   = "roles/pubsub.publisher"
  member = "serviceAccount:${var.service_account_email}"
}

resource "google_pubsub_topic_iam_member" "gcs_service_account_publisher" {
  topic  = google_pubsub_topic.message_topic.name
  role   = "roles/pubsub.publisher"
  member = "serviceAccount:service-${data.google_project.project.number}@gs-project-accounts.iam.gserviceaccount.com"
}

resource "google_storage_notification" "bucket_notification" {
  bucket         = google_storage_bucket.object_storage.name
  topic          = google_pubsub_topic.message_topic.id
  payload_format = "JSON_API_V1"

  event_types = [
    "OBJECT_FINALIZE"
  ]
}

data "google_project" "project" {
  project_id = var.project_id
}

