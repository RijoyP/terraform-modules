variable "cluster_name" {
  description = "Name of the subnet"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}

variable "resource_group_location" {
  description = "Location of the Resource Group"
  type        = string
}

variable "dns_prefix" {
  description = "node dns prefix"
  type        = string
}

variable "node_pool_name" {
  description = "node pool name"
  type        = string
}

variable "node_pool_count" {
  description = "AKS node count"
  type        = integer
}

variable "node_vm_size" {
  description = "AKS node vm size"
  type        = string
}

variable "vnet_subnet_id" {
  description = "AKS vnet intergration subnet id"
  type        = string
}