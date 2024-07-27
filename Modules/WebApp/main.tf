resource "azurerm_linux_web_app" "web_app" {
  name                = var.web_app_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id     = azurerm_app_service_plan.app_service_plan.id
  https_only          = true

  site_config {
    linux_fx_version = var.application_stack  # Example: "DOTNETCORE|6.0"
  }

  app_settings = {
    "WEBSITE_RUN_FROM_PACKAGE" = "1"
  }

  identity {
    type          = "UserAssigned",
    identity_ids  = [azurerm_role_assignment.identity.id]
  }

  # VNet Integration
  vnet_route_all_enabled = var.vnet_route_all_enabled
}