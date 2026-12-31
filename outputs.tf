output "key_vault_name" {
  value = azurerm_key_vault.lab.name
}
output "registry_id" {
  value = azurerm_container_registry.lab.id
}

output "hello_principal_id" {
  value = azurerm_user_assigned_identity.hello.principal_id
}

