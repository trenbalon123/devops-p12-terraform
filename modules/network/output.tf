output "network_id" {
  value = yandex_vpc_network.this.id
}

output "front_subnet_id" {
  value = yandex_vpc_subnet.front.id
}

output "back_subnet_id" {
  value = yandex_vpc_subnet.back.id
}
