resource "azurerm_subnet" "subnet" {
  name                 = var.subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = var.virtual_network_name
  address_prefixes     = var.subnet_address_prefixes
  dynamic "delegation" {
    for_each = var.create_delegation ? [1] : []
    content {
      name = var.delegation_name
      service_delegation {
        name = var.delegation_service
      }
    }
  }
}