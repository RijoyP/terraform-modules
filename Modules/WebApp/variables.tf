variable "web_app_name" {
  description = "Name of the Web App"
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