
### Networking Module...
module "networking" {
  ### Source path for the networking module...
  source = "./modules/networking"

  ### Pass variables to the networking module...
  vpc_name = var.vpc_name
  
  web_subnet_name   = var.web_subnet_name
  web_subnet_region = var.web_subnet_region
  web_subnet_cidr   = var.web_subnet_cidr

  app_subnet_name   = var.app_subnet_name
  app_subnet_region = var.app_subnet_region
  app_subnet_cidr   = var.app_subnet_cidr

  cloud_router_name = var.cloud_router_name
  cloud_nat_name    = var.cloud_nat_name
}


### Compute Module...
module "compute" {
  ### Source path for the compute module...
  source = "./modules/compute"

  ### Pass variables to the compute module...
  network_id    = module.networking.network_id
  web_subnet_id = module.networking.web_subnet_id
  app_subnet_id = module.networking.app_subnet_id

  instance_type = var.instance_type
  image         = var.image
  size          = var.size

  web_instance_1      = var.web_instance_1
  web_instance_1_zone = var.web_instance_1_zone

  app_instance_1 = var.app_instance_1
  app_instance_2 = var.app_instance_2

  app_instance_1_zone = var.app_instance_1_zone
  app_instance_2_zone = var.app_instance_2_zone
}


### Firewall Module...
module "firewall" {
  ### Source path for the firewall module...
  source = "./modules/firewall"

  ### Pass variables to the firewall module...
  network_id = module.networking.network_id
}































































# ### Create VPC Network...
# resource "google_compute_network" "vpc_network" {
#   name                    = var.vpc_name
#   auto_create_subnetworks = false
#   routing_mode            = "REGIONAL"
#   mtu                     = 1460
# }
# ##------------------------------------------------------------------------------------------
# ### Create web_subnet...
# resource "google_compute_subnetwork" "web_subnet" {
#   name          = var.web_subnet_name
#   ip_cidr_range = var.web_subnet_cidr
#   region        = var.web_subnet_region
#   network       = google_compute_network.vpc_network.id

#   ### Enable Private Google Access for the web_subnet to allow instances without external IPs to access Google APIs and services.
#   private_ip_google_access = true

#   ### Enable Flow Logs for the web_subnet to capture network traffic information for analysis and monitoring.
#   log_config {
#     aggregation_interval = "INTERVAL_5_SEC"
#     flow_sampling        = 0.5
#     metadata             = "INCLUDE_ALL_METADATA"
#   }
# }

# ### Create app_subnet...
# resource "google_compute_subnetwork" "app_subnet" {
#   name          = var.app_subnet_name
#   ip_cidr_range = var.app_subnet_cidr
#   region        = var.app_subnet_region
#   network       = google_compute_network.vpc_network.id

#   ### Enable Private Google Access for the app_subnet to allow instances without external IPs to access Google APIs and services.
#   private_ip_google_access = true

#   ### Enable Flow Logs for the app_subnet to capture network traffic information for analysis and monitoring.
#   log_config {
#     aggregation_interval = "INTERVAL_5_SEC"
#     flow_sampling        = 0.5
#     metadata             = "INCLUDE_ALL_METADATA"
#   }
# }
# ##------------------------------------------------------------------------------------------
# ### CREATE CLOUD ROUTER FOR APP SUBNET...
# resource "google_compute_router" "app_router" {
#   name    = "app-cloud-router"
#   region  = var.app_subnet_region
#   network = google_compute_network.vpc_network.id
# }
# ##------------------------------------------------------------------------------------------
# ### CREATE CLOUD NAT FOR APP SUBNET...
# resource "google_compute_router_nat" "app_nat" {
#   name   = "app-cloud-nat"
#   router = google_compute_router.app_router.name
#   region = var.app_subnet_region

#   # Enable NAT for all VM instances in the app_subnet to access the Internet without external IPs.
#   nat_ip_allocate_option = "AUTO_ONLY"

#   source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"

#   subnetwork {
#     name                    = google_compute_subnetwork.app_subnet.id
#     source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
#   }

#   log_config {
#     enable = true
#     filter = "ERRORS_ONLY"
#   }
# }
# ##------------------------------------------------------------------------------------------
# ### CREATE COMPUTE ENGINE VM IN WEB_SUBNET...
# ### web_vm_1
# resource "google_compute_instance" "web_vm_1" {

#   # VM name..
#   name = var.web_instance_1

#   # Machine configuration..
#   machine_type = var.instance_type

#   # GCP zone..
#   zone = var.web_instance_1_zone

#   # Boot disk configuration..
#   boot_disk {
#     initialize_params {
#       image = var.image
#       size  = var.size
#     }
#   }

#   # Attach VM to our existing web subnet..
#   network_interface {
#     network    = google_compute_network.vpc_network.id
#     subnetwork = google_compute_subnetwork.web_subnet.id

#     # Assign an ephemeral external IP
#     access_config {
#     }
#   }

#   # Tags for firewall rules to allow HTTP, HTTPS and SSH traffic to this VM instance..
#   tags = ["web-server"]
# }

# ### CREATE COMPUTE ENGINE VM IN APP_SUBNET...
# ### app_vm_1
# resource "google_compute_instance" "app_vm_1" {

#   # VM name..
#   name = var.app_instance_1

#   # Machine configuration..
#   machine_type = var.instance_type

#   # GCP zone..
#   zone = var.app_instance_1_zone

#   # Boot disk configuration..
#   boot_disk {
#     initialize_params {
#       image = var.image
#       size  = var.size
#     }
#   }

#   # Attach VM to our existing app subnet..
#   network_interface {
#     network    = google_compute_network.vpc_network.id
#     subnetwork = google_compute_subnetwork.app_subnet.id
#   }

#   # Tags for firewall rules to allow HTTP, HTTPS and SSH traffic to this VM instance..
#   tags = ["app-server"]
# }

# ### app_vm_2
# resource "google_compute_instance" "app_vm_2" {

#   # VM name..
#   name = var.app_instance_2

#   # Machine configuration..
#   machine_type = var.instance_type

#   # GCP zone..
#   zone = var.app_instance_2_zone

#   # Boot disk configuration..
#   boot_disk {
#     initialize_params {
#       image = var.image
#       size  = var.size
#     }
#   }

#   # Attach VM to our existing app subnet..
#   network_interface {
#     network    = google_compute_network.vpc_network.id
#     subnetwork = google_compute_subnetwork.app_subnet.id
#   }

#   # Tags for firewall rules to allow HTTP, HTTPS and SSH traffic to this VM instance..
#   tags = ["app-server"]
# }
# ##------------------------------------------------------------------------------------------
# ### Create firewall rules...
# ### Allow HTTP and HTTPS traffic to Web VMs...
# resource "google_compute_firewall" "allow_web_traffic" {
#   name      = "allow-web-traffic"
#   network   = google_compute_network.vpc_network.id
#   direction = "INGRESS"
#   priority  = 1000

#   # Apply rule only to Web VMs...
#   target_tags = ["web-server"]

#   allow {
#     protocol = "tcp"
#     ports    = ["80", "443"]
#   }

#   # Allow traffic from Internet...
#   source_ranges = ["0.0.0.0/0"]
# }

# ### Allow Web VMs to communicate with App VMs...
# resource "google_compute_firewall" "allow_web_to_app" {
#   name      = "allow-web-to-app"
#   network   = google_compute_network.vpc_network.id
#   direction = "INGRESS"
#   priority  = 1000

#   # Apply rule to App VMs...
#   target_tags = ["app-server"]

#   # Allow traffic originating from Web VMs...
#   source_tags = ["web-server"]

#   allow {
#     protocol = "tcp"
#     ports    = ["8080"]
#   }
# }

# ### Allow SSH through Identity-Aware Proxy (IAP)...
# resource "google_compute_firewall" "allow_iap_ssh" {
#   name      = "allow-iap-ssh"
#   network   = google_compute_network.vpc_network.id
#   direction = "INGRESS"
#   priority  = 1000

#   target_tags = ["web-server", "app-server"]

#   source_ranges = ["35.235.240.0/20"]

#   allow {
#     protocol = "tcp"
#     ports    = ["22"]
#   }
# }
# ##------------------------------------------------------------------------------------------

