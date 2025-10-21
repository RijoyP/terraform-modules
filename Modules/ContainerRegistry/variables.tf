variable "acr_name" {
  description = "Name of the Azure Container Registry"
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

variable "acr_sku" {
  description = "Container Registry cr_sku"
  type        = string
}

#variable "principal_id" {
  #description = "AKS Principle Id"
  #type        = string
#}

variable "admin_enabled" {
  description = "Admin Access Enabled"
  type        = bool
}

variable "public_access" {
  description = "Public Access Enabled"
  type        = bool
}
