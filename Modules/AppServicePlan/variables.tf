variable "app_service_plan_name" {
  description = "Name of the App Service Plan"
  type        = string
}

variable "sku_tier" {
  description = "Name of the App Service Plan tier"
  type        = string
}

variable "sku_size" {
  description = "Name of the App Service Plan size"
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