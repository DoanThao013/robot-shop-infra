terraform {
  required_version = ">= 1.5"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }

  backend "gcs" {
    bucket = "robot-shop-tfstate-project-669c83f6-d64c-4648-b15"
    prefix = "terraform/state"
  }
}
