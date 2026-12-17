output "network_id" {
  value = module.network.network_id
}

output "front_subnet_id" {
  value = module.network.front_subnet_id
}

output "back_subnet_id" {
  value = module.network.back_subnet_id
}

output "front_public_ip" {
  value = module.front.external_ip
}

output "front_private_ip" {
  value = module.front.internal_ip
}

output "back_private_ip" {
  value = module.back.internal_ip
}
