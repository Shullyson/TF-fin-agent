resource "azurerm_key_vault" "kv" {
  name                        = substr(lower("kv-${var.project}-${var.environment}-${var.location_id}-01"), 0, 24)
  location                    = var.location
  resource_group_name         = data.azurerm_resource_group.rg.name
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false
  rbac_authorization_enabled  = true
 
  sku_name = "standard"
  lifecycle {
    ignore_changes = [tags]
  }
  
}

resource "azurerm_key_vault_secret" "secret_openai_api_key" {
  name         = "azure-openai-api-key"
  key_vault_id = azurerm_key_vault.kv.id
  value        = azurerm_cognitive_account.openai.primary_access_key
}
 
 