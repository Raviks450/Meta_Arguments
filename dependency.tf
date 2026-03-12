variable "project" {
  default = "qwiklabs-gcp-03-82cc29598a89"
}


# Enable Compute Engine API
resource "google_project_service" "compute_api" {
  project            = var.project
  service            = "compute.googleapis.com"
  disable_on_destroy = false
}
# VM depends on API being enabled first
resource "google_compute_instance" "instance" {
  project      = var.project
  name         = "windows"
  machine_type = "e2-medium"
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "projects/centos-cloud/global/images/centos-stream-10-v20260310"
    }
  }

  network_interface {
    network = "default"
  }
  depends_on = [google_project_service.compute_api]
}
