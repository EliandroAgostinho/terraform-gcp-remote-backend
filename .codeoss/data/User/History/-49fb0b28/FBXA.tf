provider "google" {
  project     = "qwiklabs-gcp-02-e9e774e13bbe"
  region      = "us-central1"
}
resource "google_storage_bucket" "test-bucket-for-state" {
  name        = "qwiklabs-gcp-02-e9e774e13bbe"
  location    = "US" # Replace with EU for Europe region
  uniform_bucket_level_access = true
}
terraform {
  backend "gcs" {
    bucket  = "qwiklabs-gcp-02-e9e774e13bbe"
    prefix  = "terraform/state"
  }
}