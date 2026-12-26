output "vpc_name" {
  description = "Created VPC name"
  value       = module.networking.network_name
}

output "vpc_id" {
  description = "Created VPC ID"
  value       = module.networking.network_id
}

output "web_subnet_name" {
  description = "Created Web Subnet name"
  value       = module.networking.web_subnet_name
}

output "app_subnet_name" {
  description = "Created App Subnet name"
  value       = module.networking.app_subnet_name
}

output "cloud_router_name" {
  description = "Created Cloud Router name"
  value       = module.networking.router_name
}

output "cloud_nat_name" {
  description = "Created Cloud NAT name"
  value       = module.networking.nat_name
}

output "web_instance_1_name" {
  description = "Created Web VM Instance name"
  value       = module.compute.web_instance_1_name
}

output "app_instance_1_name" {
  description = "Created App VM Instance name"
  value       = module.compute.app_instance_1_name
}

output "app_instance_2_name" {
  description = "Created App VM Instance name"
  value       = module.compute.app_instance_2_name
}

output "google_compute_router" {
  description = "Created Cloud Router name"
  value       = module.networking.router_name
}

output "google_compute_router_nat" {
  description = "Created Cloud NAT name"
  value       = module.networking.nat_name
}



























####==========================================================================================
# output "vpc_name" {
#   description = "Created VPC name"
#   value       = google_compute_network.vpc_network.name
# }

# output "vpc_id" {
#   description = "Created VPC ID"
#   value       = google_compute_network.vpc_network.id
# }

# output "web_subnet_name" {
#   description = "Created Web Subnet name"
#   value       = google_compute_subnetwork.web_subnet.name
# }

# output "web_subnet_ip_range" {
#   value = google_compute_subnetwork.web_subnet.ip_cidr_range
# }

# output "app_subnet_name" {
#   description = "Created App Subnet name"
#   value       = google_compute_subnetwork.app_subnet.name
# }

# output "app_subnet_ip_range" {
#   value = google_compute_subnetwork.app_subnet.ip_cidr_range
# }

# output "web_instance_1_name" {
#   description = "Created Web VM Instance name"
#   value       = google_compute_instance.web_vm_1.name
# }

# output "app_instance_1_name" {
#   description = "Created App VM Instance name"
#   value       = google_compute_instance.app_vm_1.name
# }

# output "app_instance_2_name" {
#   description = "Created App VM Instance name"
#   value       = google_compute_instance.app_vm_2.name
# }

# output "google_compute_router" {
#   description = "Created Cloud Router name"
#   value       = google_compute_router.app_router.name
# }

# output "google_compute_router_nat" {
#   description = "Created Cloud Router NAT name"
#   value       = google_compute_router_nat.app_nat.name
# }


