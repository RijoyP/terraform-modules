resource "azurerm_postgresql_flexible_server" "psql" {
  name                   = var.name
  location               = var.location
  resource_group_name    = var.resource_group_name
  version                = "13"
  administrator_login    = var.administrator_login
  administrator_password = var.administrator_login_password
  
  storage_mb = 32768
  sku_name   = "B_Standard_B1ms"
  
  backup_retention_days = 7
  
  lifecycle {
    prevent_destroy = false
  }
}

# Firewall rule to allow Azure services
resource "azurerm_postgresql_flexible_server_firewall_rule" "azure_services" {
  name             = "AllowAzureServices"
  server_id        = azurerm_postgresql_flexible_server.psql.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}

# Create a default database
resource "azurerm_postgresql_flexible_server_database" "default_db" {
  name      = "default_db"
  server_id = azurerm_postgresql_flexible_server.psql.id
  charset   = "UTF8"
  collation = "en_US.utf8"
}