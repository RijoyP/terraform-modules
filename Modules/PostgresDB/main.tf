resource "azurerm_postgresql_flexible_server_database" "psql" {
  name                = var.name
  resource_group_name = var.resource_group_name
  server_name         = var.server_name
  collation           = "en_US.utf8"
  charset             = "UTF8"
}

