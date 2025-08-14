
resource "azurerm_kubernetes_cluster" "aks" {
  name                = "${var.environment}-aks"
  location            = var.location
  resource_group_name = "${var.environment}-rg"
  dns_prefix          = "${var.environment}-dns"

  default_node_pool {
    name           = "default"
    node_count     = 2
    vm_size        = "Standard_DS2_v2"
    vnet_subnet_id = var.vnet_subnet_id
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
  }

  tags = {
    environment = var.environment
  }
}
