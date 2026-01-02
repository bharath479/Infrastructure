resource "google_project_iam_member" "compute_viewer" {
  project = var.project_id
  role    = "roles/compute.viewer"
  member  = "serviceAccount:${var.service_account_email}"
}
resource "google_project_iam_member" "storage_viewer" {
  project = var.project_id
  role    = "roles/storage.viewer"
  member  = "serviceAccount:${var.service_account_email}"
}