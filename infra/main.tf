module "rg" {
  source   = "./modules/resource-group"
  rg_name  = var.rg_name
  location = var.location
}


module "network" {
  source            = "./modules/network"
  rg_name           = module.rg.rg_name
  location          = var.location
  vnet_name         = var.vnet_name
  address_space     = var.vnet_address_space
  aks_subnet_name   = var.aks_subnet_name
  aks_subnet_prefix = var.aks_subnet_prefix

  depends_on = [
    module.rg
  ]
}


module "log_analytics" {
  source   = "./modules/log-analytics"
  rg_name  = module.rg.rg_name
  location = var.location

  depends_on = [
    module.network
  ]
}


module "acr" {
  source   = "./modules/acr"
  rg_name  = module.rg.rg_name
  location = var.location
  acr_name = var.acr_name

  depends_on = [
    module.network
  ]
}


module "aks" {
  source                     = "./modules/aks"
  rg_name                    = module.rg.rg_name
  location                   = var.location
  aks_name                   = var.aks_name
  aks_subnet_id              = module.network.aks_subnet_id
  log_analytics_workspace_id = module.log_analytics.law_id
  node_vm_size               = var.node_vm_size
  node_count                 = var.node_count
  acr_id                     = module.acr.acr_id

  depends_on = [
    module.rg,
    module.network,
    module.log_analytics,
    module.acr
  ]
}
