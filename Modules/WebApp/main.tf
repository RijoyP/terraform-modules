resource "azurerm_app_service" "webapp" {
  name                = var.webapp.name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  app_service_plan_id = azurerm_app_service_plan.asp.id

  site_config {
    linux_fx_version = var.webapp.runtime
  }

  os_type = var.webapp.os_type
}