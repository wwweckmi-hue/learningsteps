output "aks_name" { value = azurerm_kubernetes_cluster.main.name }
output "aks_get_credentials" { value = "az aks get-credentials --resource-group ${data.azurerm_resource_group.main.name} --name ${azurerm_kubernetes_cluster.main.name}" }
output "postgres_fqdn" { value = azurerm_postgresql_flexible_server.main.fqdn }
output "key_vault_name" { value = azurerm_key_vault.main.name }
