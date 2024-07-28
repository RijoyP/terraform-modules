resource "azurerm_logic_app_standard" "logic_app" {
  name                        = var.logic_app_name
  resource_group_name         = var.resource_group_name
  location                    = var.resource_group_location
  storage_account_name        = var.storage_account_name
  storage_account_access_key  = var.storage_account_access_key
  app_service_plan_id         = var.app_service_plan_id
  virtual_network_subnet_id   = var.virtual_network_subnet_id

  identity {
    type          = "UserAssigned"
    identity_ids  = [var.identity_ids]
  }

  app_settings = {
    "FUNCTIONS_WORKER_RUNTIME"     = "node"
    "WEBSITE_NODE_DEFAULT_VERSION" = "~18"
  }
}