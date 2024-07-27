output "webapp_private_endpoint_id" {
  value = azurerm_private_endpoint.pe.id
}

output "private_service_connection" {
  value = azurerm_private_endpoint.example.private_service_connection
}