output "web_instance_1_name" {
  value = google_compute_instance.web_vm_1.name
}

output "app_instance_1_name" {
  value = google_compute_instance.app_vm_1.name
}

output "app_instance_2_name" {
  value = google_compute_instance.app_vm_2.name
}