variable "logic_app_name" {
  description = "Name of the logic app"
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

variable "storage_account_name" {
  description = "Name of the Storage Account Name"
  type        = string
}

variable "app_service_plan_id" {
  description = "App service of the Storage Account Name"
  type        = string
}

variable "storage_account_access_key" {
  description = "Storage Account access key"
  type        = string
}

variable "identity_ids" {
  description = "User idenity id"
  type        = string
}

variable "virtual_network_subnet_id" {
  description = "vnet integration"
  type        = string
}

