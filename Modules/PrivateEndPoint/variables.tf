variable "subnet_id" {
  description = "ID of the subnet for private endpoints"
  type        = string
}

variable "private_endpoint_name" {
  description = "private endpoint name"
  type        = string
}

variable "private_endpoint_service_name" {
  description = "private endpoint service name"
  type        = string
}
variable "resource_id" {
  description = "Resource ID of the Storage Account"
  type        = string
}

variable "sub_resource_name" {
  description = "Resource ID of the Container Registry"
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