provider "google" {
  project = var.project_id
  region  = var.region
}

module "vpc" {
  source       = "./modules/vpc"
  project_id   = var.project_id
  region       = var.region
  project_name = var.project_name
}

module "gke" {
  source              = "./modules/gke"
  project_id          = var.project_id
  region              = var.region
  zone                = var.zone
  project_name        = var.project_name
  network_name        = module.vpc.network_name
  subnetwork_name     = module.vpc.staging_subnetwork
  pods_range_name     = "pods-staging"
  services_range_name = "services-staging"
}

module "secret_manager" {
  source       = "./modules/secret_manager"
  project_id   = var.project_id
  project_name = var.project_name
  db_password  = var.db_password
}
