variable "subnet_id" {
  description = "ID of the subnet for private endpoints"
  type        = string
}

variable "private_endpoint_name" {
  description = "Resource ID of the Web App"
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
