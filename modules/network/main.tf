resource "yandex_vpc_network" "this" {
  name = var.network_name
}

resource "yandex_vpc_subnet" "front" {
  name           = var.front_subnet_name
  zone           = var.front_zone
  network_id     = yandex_vpc_network.this.id
  v4_cidr_blocks = [var.front_cidr]
}

resource "yandex_vpc_subnet" "back" {
  name           = var.back_subnet_name
  zone           = var.back_zone
  network_id     = yandex_vpc_network.this.id
  v4_cidr_blocks = [var.back_cidr]
}
