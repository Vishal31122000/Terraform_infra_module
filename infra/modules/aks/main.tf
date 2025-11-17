resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.aks_name
  location            = var.location
  resource_group_name = var.rg_name
  dns_prefix          = "DevOps-AKS"

  default_node_pool {
  name                  = "nodepool1"
  vm_size               = var.node_vm_size
  node_count            = null
  auto_scaling_enabled  = true
  min_count             = 1
  max_count             = 3
  vnet_subnet_id        = var.aks_subnet_id
}


  identity {
    type = "SystemAssigned"
  }

  network_profile {
  network_plugin     = "azure"
  service_cidr       = "10.2.0.0/24"
  dns_service_ip     = "10.2.0.10"
}

  tags = {
    environment = "dev"
  }
}


