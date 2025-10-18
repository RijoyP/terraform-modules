resource "azurerm_kubernetes_cluster" "example" {
  name                = var.cluster_name
  location            = var.resource_group_location
  resource_group_name = var.resource_group_name
  dns_prefix          = var.dns_prefix

  default_node_pool {
    name            = var.node_pool_name
    node_count      = var.node_pool_count
    vm_size         = var.node_vm_size
    vnet_subnet_id  = var.vnet_subnet_id
  }

  identity {
    type = "SystemAssigned"
  }

    # Enable workload identity
  oidc_issuer_enabled       = true
  workload_identity_enabled = true
 
}

# Create User Assigned Managed Identity for Workload Identity
resource "azurerm_user_assigned_identity" "workload_identity" {
  name                = "${var.cluster_name}-workload-identity"
  location            = var.resource_group_location
  resource_group_name = var.resource_group_name
}

# Create Federated Identity Credential
resource "azurerm_federated_identity_credential" "workload_identity" {
  name                = "${var.cluster_name}-federated-credential"
  resource_group_name = var.resource_group_name
  parent_id           = azurerm_user_assigned_identity.workload_identity.id
  audience            = ["api://AzureADTokenExchange"]
  issuer              = azurerm_kubernetes_cluster.aks.oidc_issuer_url
  subject             = "system:serviceaccount:default:workload-identity-sa"
}

