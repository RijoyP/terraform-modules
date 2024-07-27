resource "azurerm_logic_app_standard" "logic_app" {
  name                        = var.logic_app_name
  resource_group_name         = var.resource_group_name
  location                    = var.resource_group_location
  sku_name                    = var.sku_name
  storage_account_name        = var.storage_account_name
  storage_account_access_key  = var.storage_account_access_key

  identity {
    type          = "UserAssigned"
    identity_ids  = [azurerm_role_assignment.identity.id]
  }

  app_settings = {
    "FUNCTIONS_WORKER_RUNTIME"     = "node"
    "WEBSITE_NODE_DEFAULT_VERSION" = "~18"
  }
}