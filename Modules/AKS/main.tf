resource "azurerm_kubernetes_cluster" "example" {
  name                = "example-aks-cluster"
  location            = var.resource_group_location
  resource_group_name = var.resource_group_name
  dns_prefix          = "exampleaks"

  default_node_pool {
    name            = var.node_pool_name
    node_count      = var.node_pool_count
    vm_size         = var.node_vm_size
    vnet_subnet_id  = var.vnet_subnet_id
  }

  identity {
    type = "SystemAssigned"
  }
 
}