resource "google_storage_bucket" "this" {
    for_each = var.buckets # keyed: this["raw"], this["curated"]
    project = var.project_id
    name = "${var.project_id}-${each.key}"
    location = var.region
    uniform_bucket_level_access = true   
    versioning {
      enabled = each.value.versioning
    }
}

resource "google_compute_instance" "vm" {
    name = "app-${var.env}"
    project = var.project_id
    zone = "${var.region}-b"
    machine_type = "e2-micro"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      subnetwork = var.subnet
    }
}