output "resource_group" {
  value = module.rg.rg_name
}

output "acr_login_server" {
  value = module.acr.acr_login_server
}

output "aks_name" {
  value = module.aks.aks_name
}
