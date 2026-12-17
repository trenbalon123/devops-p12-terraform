module "network" {
  source = "../../modules/network"

  network_name      = "${var.env_name}-net"
  front_subnet_name = "${var.env_name}-front-subnet"
  front_zone        = var.front_zone
  front_cidr        = var.front_cidr
  back_subnet_name  = "${var.env_name}-back-subnet"
  back_zone         = var.back_zone
  back_cidr         = var.back_cidr
}

module "front" {
  source = "../../modules/compute"

  name                = "${var.env_name}-front"
  env_name            = var.env_name
  zone                = var.front_zone
  subnet_id           = module.network.front_subnet_id
  image_family        = var.image_family
  ssh_public_key_path = var.ssh_public_key_path
  nat                 = true
  install_nginx       = true
}

module "back" {
  source = "../../modules/compute"

  name                = "${var.env_name}-back"
  env_name            = var.env_name
  zone                = var.back_zone
  subnet_id           = module.network.back_subnet_id
  image_family        = var.image_family
  ssh_public_key_path = var.ssh_public_key_path
  nat                 = false
  install_nginx       = false
}
