resource "google_container_cluster" "primary" {
  name     = "${var.project_name}-gke"
  location = var.zone        # đổi từ region → zone cụ thể
  project  = var.project_id

  remove_default_node_pool = true
  initial_node_count       = 1

  network    = var.network_name
  subnetwork = var.subnetwork_name

  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  ip_allocation_policy {
    cluster_secondary_range_name  = var.pods_range_name
    services_secondary_range_name = var.services_range_name
  }

  addons_config {
    horizontal_pod_autoscaling { disabled = false }
  }

  deletion_protection = false
}

resource "google_container_node_pool" "primary_nodes" {
  name       = "${var.project_name}-node-pool"
  location   = var.zone      # đổi từ region → zone cụ thể
  cluster    = google_container_cluster.primary.name
  project    = var.project_id
  node_count = 2             # 2 node đúng như thiết kế

  node_config {
    machine_type = "e2-medium"
    disk_size_gb = 50

    workload_metadata_config {
      mode = "GKE_METADATA"
    }

    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }
}
