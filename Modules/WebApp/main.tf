resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_app_service_plan" "asp" {
  name                = var.app_service_plan.name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku {
    tier     = var.app_service_plan.sku
    size     = var.app_service_plan.sku
    capacity = var.app_service_plan.capacity
  }
}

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