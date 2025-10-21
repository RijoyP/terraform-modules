resource "azurerm_container_registry" "acr" {
  name                          = var.acr_name
  resource_group_name           = var.resource_group_name
  location                      = var.resource_group_location
  sku                           = var.acr_sku
  admin_enabled                 = var.admin_enabled
  public_network_access_enabled = var.public_access
  zone_redundancy_enabled       = false
}


#resource "azurerm_role_assignment" "acr_pull" {
  #scope                = azurerm_container_registry.acr.id
  #role_definition_name = "AcrPull"
  #principal_id         = var.principal_id
#}