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

variable "create_delegation" {
  description = "Whether to create a subnet delegation for Microsoft.Web/serverFarms"
  type        = bool
  default     = false
}

variable "delegation_name" {
  description = "The name of the delegation"
  type        = string
  default     = "webapp-delegation"
}

variable "delegation_service" {
  description = "The service to delegate to"
  type        = string
  default     = "Microsoft.Web/serverFarms"
}