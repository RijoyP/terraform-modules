resource "azurerm_linux_web_app" "web_app" {
  name                       = var.web_app_name
  location                   = var.resource_group_location
  resource_group_name        = var.resource_group_name
  service_plan_id            = var.service_plan_id
  https_only                 = true
  virtual_network_subnet_id  = var.virtual_network_subnet_id

  site_config {
    linux_fx_version = var.application_stack  # Example: "DOTNETCORE|6.0"
  }

  app_settings = {
    "WEBSITE_RUN_FROM_PACKAGE" = "1"
  }

  identity {
    type          = "UserAssigned"
    identity_ids  = [azurerm_role_assignment.identity.id]
  }

  # VNet Integration
  vnet_route_all_enabled = var.vnet_route_all_enabled
}