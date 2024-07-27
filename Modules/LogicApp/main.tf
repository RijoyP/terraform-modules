resource "azurerm_logic_app_standard" "logic_app" {
  name                        = var.logic_app_name
  resource_group_name         = azurerm_resource_group.rg.name
  location                    = azurerm_resource_group.rg.location
  sku_name                    = var.sku_name
  storage_account_name        = azurerm_storage_account.storage.storage_account_name
  storage_account_access_key  = azurerm_storage_account.storage.storage_account_access_key

  identity {
    type          = "UserAssigned",
    identity_ids  = [azurerm_role_assignment.identity.id]
  }

  app_settings = {
    "FUNCTIONS_WORKER_RUNTIME"     = "node"
    "WEBSITE_NODE_DEFAULT_VERSION" = "~18"
  }
}