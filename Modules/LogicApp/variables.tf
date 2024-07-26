variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "logic_app" {
  description = "Logic App object"
  type = object({
    name          = string
    definition    = string
    parameters    = map(string)
  })
}