variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the virtual network"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}


variable "subnet_address_prefixes" {
  description = "Address prefixes for the subnet"
  type        = list(string)
}