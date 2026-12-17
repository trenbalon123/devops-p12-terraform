variable "env_name" {
  type    = string
  default = "prod"
}

variable "front_zone" {
  type    = string
  default = "ru-central1-a"
}

variable "back_zone" {
  type    = string
  default = "ru-central1-d"
}

variable "front_cidr" {
  type    = string
  default = "10.20.1.0/24"
}

variable "back_cidr" {
  type    = string
  default = "10.20.2.0/24"
}

variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/id_ed25519.pub"
}

variable "image_family" {
  type    = string
  default = "ubuntu-2404-lts"
}
