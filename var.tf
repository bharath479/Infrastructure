variable "project_id" {
  default = "glass-ally-479415-q8"
}
variable "region" {
  default = "us-central1"
}
variable "zone" {
  default = "us-central1-a"
}
 variable "credentials" {
   default = "C:\\Users\\BharathSaiDadi\\TerraForm\\glass-ally-479415-q8-4a3b829198cf.json"
 }

variable "service_account_email" {
  description = "Email of an existing service account to grant Pub/Sub publisher role (example: my-sa@PROJECT.iam.gserviceaccount.com). Leave empty to skip creating the IAM binding."
  type        = string
  default     = "personal-sa@glass-ally-479415-q8.iam.gserviceaccount.com"
}

variable "service_account_roles" {
  description = "List of IAM roles to grant to the provided service account at the project level."
  type        = list(string)
  default     = [
    "roles/pubsub.publisher",
    "roles/pubsub.editor",
    "roles/storage.objectAdmin",
  ]
}