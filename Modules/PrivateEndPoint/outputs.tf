output "logic_app_id" {
  value = azurerm_logic_app_workflow.logic_app.id
}

output "private_endpoint_ip" {
  value = azurerm_private_endpoint.private_endpoint.private_ip_address
}