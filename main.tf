# main.tf
terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
      version = "~> 5.0"
    }
  }

  # Configure the GCS backend to store the state file.
  # The bucket for the state file MUST be created manually once.
  backend "gcs" {
    bucket = "terraform-state-bucket-singular-style-462604-p1"
    prefix = "terraform/state"
  }
}

# Configure the Google Cloud provider
provider "google" {
  project = "singular-style-462604-p1"
  region  = "us-central1"
}

# Resource for a second, general-purpose Cloud Storage bucket
resource "google_storage_bucket" "my_first_bucket" {
  name          = "my-app-bucket-singular-style-462604-p1"
  location      = "US-CENTRAL1"
  project       = "singular-style-462604-p1"
  uniform_bucket_level_access = true
  labels = {
    env = "dev"
    managed_by = "terraform"
  }
}