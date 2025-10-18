variable "name" {
  description = "Name of the PostgreSQL server"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "administrator_login" {
  description = "Administrator login"
  type        = string
}

variable "administrator_login_password" {
  description = "Administrator password"
  type        = string
  sensitive   = true
}