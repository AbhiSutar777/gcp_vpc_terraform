### Create Web VM
resource "google_compute_instance" "web_vm_1" {

  name         = var.web_instance_1
  machine_type = var.instance_type
  zone         = var.web_instance_1_zone

  boot_disk {
    initialize_params {
      image = var.image
      size  = var.size
    }
  }

  network_interface {
    network    = var.network_id
    subnetwork = var.web_subnet_id

    access_config {
    }
  }

  tags = ["web-server"]
}

### Create App VM 1
resource "google_compute_instance" "app_vm_1" {

  name         = var.app_instance_1
  machine_type = var.instance_type
  zone         = var.app_instance_1_zone

  boot_disk {
    initialize_params {
      image = var.image
      size  = var.size
    }
  }

  network_interface {
    network    = var.network_id
    subnetwork = var.app_subnet_id
  }

  tags = ["app-server"]
}

### Create App VM 2
resource "google_compute_instance" "app_vm_2" {

  name         = var.app_instance_2
  machine_type = var.instance_type
  zone         = var.app_instance_2_zone

  boot_disk {
    initialize_params {
      image = var.image
      size  = var.size
    }
  }

  network_interface {
    network    = var.network_id
    subnetwork = var.app_subnet_id
  }

  tags = ["app-server"]
}
