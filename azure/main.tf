# 资源组
resource "azurerm_resource_group" "rg" {
  name     = "multi-cloud-aks-rg"
  location = var.azure_location
}

# VNet
resource "azurerm_virtual_network" "vnet" {
  name                = "multi-cloud-vnet"
  address_space       = ["10.1.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

# 私有子网 1
resource "azurerm_subnet" "private_1" {
  name                 = "private-subnet-1"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.1.1.0/24"]
}

# 私有子网 2
resource "azurerm_subnet" "private_2" {
  name                 = "private-subnet-2"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.1.2.0/24"]
}

# AKS 集群
resource "azurerm_kubernetes_cluster" "main" {
  name                = "multi-cloud-aks"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "multi-cloud-aks"
  auto_scaler_profile {
    min_node_count = 1
    max_node_count = 4  # 自动扩缩容
  }
  default_node_pool {
    name       = "worker"
    node_count = 2
    vnet_subnet_id = azurerm_subnet.private_1.id
  }
}

# Azure Monitor 日志
resource "azurerm_log_analytics_workspace" "aks_logs" {
  name                = "multi-cloud-logs"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku                 = "PerGB2018"
}