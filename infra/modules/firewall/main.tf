
### Allow HTTP and HTTPS traffic to Web VMs
resource "google_compute_firewall" "allow_web_traffic" {
  name      = "allow-web-traffic"
  network   = var.network_id
  direction = "INGRESS"
  priority  = 1000

  target_tags = ["web-server"]

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = ["0.0.0.0/0"]
}

### Allow Web VMs to communicate with App VMs
resource "google_compute_firewall" "allow_web_to_app" {
  name      = "allow-web-to-app"
  network   = var.network_id
  direction = "INGRESS"
  priority  = 1000

  target_tags = ["app-server"]
  source_tags = ["web-server"]

  allow {
    protocol = "tcp"
    ports    = ["8080"]
  }
}

### Allow SSH through IAP
resource "google_compute_firewall" "allow_iap_ssh" {
  name      = "allow-iap-ssh"
  network   = var.network_id
  direction = "INGRESS"
  priority  = 1000

  target_tags = ["web-server", "app-server"]

  source_ranges = ["35.235.240.0/20"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
