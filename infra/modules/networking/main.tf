
### Create VPC Network
resource "google_compute_network" "vpc_network" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
  mtu                     = 1460
}

### Create Web Subnet
resource "google_compute_subnetwork" "web_subnet" {
  name          = var.web_subnet_name
  ip_cidr_range = var.web_subnet_cidr
  region        = var.web_subnet_region
  network       = google_compute_network.vpc_network.id

  private_ip_google_access = true

  log_config {
    aggregation_interval = "INTERVAL_5_SEC"
    flow_sampling        = 0.5
    metadata             = "INCLUDE_ALL_METADATA"
  }
}

### Create App Subnet
resource "google_compute_subnetwork" "app_subnet" {
  name          = var.app_subnet_name
  ip_cidr_range = var.app_subnet_cidr
  region        = var.app_subnet_region
  network       = google_compute_network.vpc_network.id

  private_ip_google_access = true

  log_config {
    aggregation_interval = "INTERVAL_5_SEC"
    flow_sampling        = 0.5
    metadata             = "INCLUDE_ALL_METADATA"
  }
}

### Create Cloud Router
resource "google_compute_router" "app_router" {
  name    = var.cloud_router_name
  region  = var.app_subnet_region
  network = google_compute_network.vpc_network.id
}

### Create Cloud NAT
resource "google_compute_router_nat" "app_nat" {
  name   = var.cloud_nat_name
  router = google_compute_router.app_router.name
  region = var.app_subnet_region

  nat_ip_allocate_option = "AUTO_ONLY"

  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"

  subnetwork {
    name                    = google_compute_subnetwork.app_subnet.id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}
