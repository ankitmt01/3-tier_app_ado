
output "aks_name" {
  value = module.aks.aks_name
}

output "keyvault_uri" {
  value = module.keyvault.keyvault_uri
}

output "acr_name" {
  value = module.acr.acr_name
}

output "subnet_id" {
  value = module.network.subnet_id
}
