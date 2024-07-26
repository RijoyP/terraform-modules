variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "app_service_plan" {
  description = "App Service Plan object"
  type = object({
    name     = string
    sku      = string
    capacity = number
  })
}

variable "webapp" {
  description = "Web App object"
  type = object({
    name       = string
    os_type    = string
    runtime    = string
  })
}