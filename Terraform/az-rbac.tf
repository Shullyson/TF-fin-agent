resource "azurerm_role_assignment" "kv_iam_devops_spn" {
  scope                = azurerm_key_vault.kv.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = data.azurerm_client_config.current.object_id
}
 
resource "azurerm_role_assignment" "kv_iam_function_app" {
  scope                = azurerm_key_vault.kv.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = azurerm_linux_function_app.func.identity.0.principal_id
}