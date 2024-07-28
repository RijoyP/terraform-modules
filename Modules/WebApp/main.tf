resource "azurerm_linux_web_app" "web_app" {
  name                          = var.web_app_name
  location                      = var.resource_group_location
  resource_group_name           = var.resource_group_name
  service_plan_id               = var.service_plan_id
  https_only                    = true
  virtual_network_subnet_id     = var.virtual_network_subnet_id
  public_network_access_enabled = false

  site_config {
    linux_fx_version = var.application_stack  # Example: "DOTNETCORE|6.0"
  }

  app_settings = {
    "WEBSITE_RUN_FROM_PACKAGE" = "1"
  }

  identity {
    type          = "UserAssigned"
    identity_ids  = [var.identity_ids]
  }

}