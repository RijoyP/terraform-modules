resource "azurerm_private_dns_zone_virtual_network_link" "dnslink" {
  name                  = "${var.private_dns_name}-link"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = var.private_dns_name
  virtual_network_id    = var.virtual_network_id
}
