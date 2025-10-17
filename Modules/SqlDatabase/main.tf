resource "azurerm_mssql_database" "db" {
  name      = var.name
  server_id = var.server_id
  sku_name  = "Basic"
  collation = "SQL_Latin1_General_CP1_CI_AS"

  lifecycle {
    prevent_destroy = false
  }
}