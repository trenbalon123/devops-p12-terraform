variable "network_name" {
  type        = string
  description = "VPC network name"
}

variable "front_subnet_name" {
  type        = string
  description = "Front subnet name"
}

variable "front_zone" {
  type        = string
  description = "Availability zone for front subnet"
}

variable "front_cidr" {
  type        = string
  description = "IPv4 CIDR block for front subnet"
}

variable "back_subnet_name" {
  type        = string
  description = "Back subnet name"
}

variable "back_zone" {
  type        = string
  description = "Availability zone for back subnet"
}

variable "back_cidr" {
  type        = string
  description = "IPv4 CIDR block for back subnet"
}
