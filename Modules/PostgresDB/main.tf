resource "azurerm_postgresql_flexible_server_database" "psql" {
  name                = var.name
  #resource_group_name = var.resource_group_name
  server_id           = var.server_id
  collation           = "en_US.utf8"
  charset             = "UTF8"
}

