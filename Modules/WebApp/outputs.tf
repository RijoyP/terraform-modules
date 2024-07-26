output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}

output "app_service_plan_id" {
  value = azurerm_app_service_plan.asp.id
}

output "webapp_url" {
  value = azurerm_app_service.webapp.default_site_hostname
}