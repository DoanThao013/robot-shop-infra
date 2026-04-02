output "network_name"          { value = google_compute_network.vpc.name }
output "staging_subnetwork"    { value = google_compute_subnetwork.staging.name }
output "production_subnetwork" { value = google_compute_subnetwork.production.name }
