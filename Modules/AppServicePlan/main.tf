resource "azurerm_app_service_plan" "asp" {
  name                = var.app_service_plan_name
  location            = var.resource_group_name
  resource_group_name = var.resource_group_location
  kind                = "Linux"
  
  sku {
    tier = var.sku_tier
    size = var.sku_size
  }
}