resource "azurerm_linux_web_app" "web_app" {
  name                          = var.web_app_name
  location                      = var.resource_group_location
  resource_group_name           = var.resource_group_name
  service_plan_id               = var.service_plan_id
  https_only                    = true
  virtual_network_subnet_id     = var.virtual_network_subnet_id
  public_network_access_enabled = false

  site_config {
    minimum_tls_version = "1.2"
    vnet_route_all_enabled = true
    container_registry_use_manage_identity = true
    container_registry_managed_identity_client_id = var.principle_id
  }

  app_settings = {
    "WEBSITES_ENABLE_APP_SERVICE_STORAGE" = "false"
    "DOCKER_REGISTRY_SERVER_URL"          = var.login_server"
  }
  identity {
    type          = "UserAssigned"
    identity_ids  = [var.identity_ids]
  }

}