variable "web_app_name" {
  description = "Name of the Web App"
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

variable "application_stack" {
  description = "The application stack to use for the Linux Web App"
  type        = string
}

variable "vnet_route_all_enabled" {
  description = "Enable VNet route for all outbound traffic"
  type        = bool
  default     = false
}

variable "service_plan_id" {
  description = "App service of the Storage Account Name"
  type        = string
}


variable "identity_ids" {
  description = "User idenity id"
  type        = string
}

variable "principle_id" {
  description = "User principle id"
  type        = string
}

variable "login_server"
{
  description = "Container Registyr server url"
  type        = string
}


variable "virtual_network_subnet_id" {
  description = "vnet integration"
  type        = string
}