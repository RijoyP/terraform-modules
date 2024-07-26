resource "azurerm_private_dns_zone" "dnz" {
  name                = "privatelink.${var.dns_name}.core.windows.net"
  resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_private_dns_zone_virtual_network_link" "dnslink" {
  name                  = "${var.dns_name}-dns-link"
  resource_group_name   = azurerm_resource_group.rg.name
  private_dns_zone_name = azurerm_private_dns_zone.dnz.name
  virtual_network_id    = var.virtual_network_id
}

resource "azurerm_private_dns_a_record" "dnsrecord" {
  name                = var.resource_name
  zone_name           = azurerm_private_dns_zone.dnz.name
  resource_group_name = azurerm_resource_group.rg.name
  ttl                 = 3600
  records             = [azurerm_private_endpoint.pe.private_service_connection[0].private_ip_address]
}

