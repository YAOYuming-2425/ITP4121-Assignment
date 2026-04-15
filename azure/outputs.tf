output "aks_endpoint" { value = azurerm_kubernetes_cluster.main.kube_config.0.host }
output "private_subnets" { value = [azurerm_subnet.private_1.id, azurerm_subnet.private_2.id] }