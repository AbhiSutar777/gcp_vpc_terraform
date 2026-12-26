output "network_id" {
  value = google_compute_network.vpc_network.id
}

output "network_name" {
  value = google_compute_network.vpc_network.name
}

output "web_subnet_id" {
  value = google_compute_subnetwork.web_subnet.id
}

output "app_subnet_id" {
  value = google_compute_subnetwork.app_subnet.id
}

output "web_subnet_name" {
  value = google_compute_subnetwork.web_subnet.name
}

output "app_subnet_name" {
  value = google_compute_subnetwork.app_subnet.name
}

output "router_name" {
  value = google_compute_router.app_router.name
}

output "nat_name" {
  value = google_compute_router_nat.app_nat.name
}