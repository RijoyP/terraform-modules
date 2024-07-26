resource "azurerm_private_endpoint" "pe" {
  name                = var.private_endpoint_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  subnet_id           = var.subnet_id

  private_service_connection {
    name                           = var.private_endpoint_service_name
    private_connection_resource_id = var.resource_id
    subresource_names              = [var.sub_resource_name]
    is_manual_connection           = false
  }
}
