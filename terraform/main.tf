
module "network" {
  source = "./modules/network"
}

module "keyvault" {
  source = "./modules/keyvault"
}

module "acr" {
  source = "./modules/acr"
}

module "aks" {
  source         = "./modules/aks"
  vnet_subnet_id = module.network.subnet_id
  acr_name       = module.acr.acr_name
}
