resource "azurerm_private_dns_zone" "dnz" {
  name                = "privatelink.${var.dns_name}.core.windows.net"
  resource_group_name = var.resource_group_name
}

resource "azurerm_private_dns_a_record" "dnsrecord" {
  name                = var.resource_name
  zone_name           = azurerm_private_dns_zone.dnz.name
  resource_group_name = var.resource_group_name
  ttl                 = 10
  records             = [var.private_ip_address]
}

