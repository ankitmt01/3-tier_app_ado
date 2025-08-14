
variable "environment" {
  type    = string
  default = "dev"
}

variable "location" {
  type    = string
  default = "East US"
}

variable "vnet_subnet_id" {
  type    = string
  default = "/subscriptions/xxxx/resourceGroups/dev-rg/providers/Microsoft.Network/virtualNetworks/dev-vnet/subnets/dev-subnet"
}

variable "acr_name" {
  type    = string
  default = "devacr123"
}
