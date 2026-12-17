locals {
  cloud_init = <<-EOT
    #cloud-config
    package_update: true
    packages:
      - nginx
    write_files:
      - path: /var/www/html/index.html
        content: |
          Hello from ${var.name} (${var.env_name})
    runcmd:
      - systemctl enable --now nginx
  EOT
}

resource "yandex_compute_disk" "boot" {
  name     = "${var.name}-boot"
  type     = var.disk_type
  zone     = var.zone
  size     = var.disk_size
  image_id = data.yandex_compute_image.ubuntu.id
}

resource "yandex_compute_instance" "vm" {
  name        = var.name
  platform_id = var.platform_id
  zone        = var.zone

  resources {
    cores  = var.cores
    memory = var.memory
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot.id
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.nat
  }

  metadata = merge(
    {
      ssh-keys = "${var.ssh_user}:${file(var.ssh_public_key_path)}"
    },
    var.install_nginx ? { user-data = local.cloud_init } : {}
  )
}
