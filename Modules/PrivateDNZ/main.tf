resource "azurerm_private_dns_zone" "dnz" {
  name                = "privatelink.${var.dns_name}.core.windows.net"
  resource_group_name = var.resource_group_name
}

