resource "azurerm_linux_function_app" "func" {
  name                       = lower("func-${var.project}-${var.environment}-${var.location_id}-01")
  location                   = data.azurerm_resource_group.rg.location
  resource_group_name        = data.azurerm_resource_group.rg.name
  service_plan_id            = azurerm_service_plan.asp.id
  storage_account_name       = azurerm_storage_account.storage_function.name
  storage_account_access_key = azurerm_storage_account.storage_function.primary_access_key

  identity {
    type = "SystemAssigned"
  }
  site_config {
    application_stack {
      python_version = "3.12"
    }
    application_insights_connection_string = azurerm_application_insights.insight.connection_string
    application_insights_key               = azurerm_application_insights.insight.instrumentation_key
  }



  app_settings = {
    "BLOB_CONNECTION_STRING" = azurerm_storage_account.storage.primary_connection_string
    "BLOB_PREFIX"            = "sharepoint-data"
    "SHAREPOINT_CONTAINER"   = "finance-it-agent"
    "AI_FOUND_API_KEY"  = "@Microsoft.KeyVault(SecretUri=${azurerm_key_vault_secret.secret_ai_found_api_key.id})"
    "AI_FOUND_ENDPOINT" = "https://${azurerm_cognitive_account.openai.name}.openai.azure.com/openai/deployments/${azurerm_cognitive_deployment.openai_model_GPT4.name}/chat/completions?api-version=2025-01-01-preview"
    "SEARCH_ENDPOINT"   = "https://${azurerm_search_service.aisearch.name}.search.windows.net"
    "SEARCH_KEY"        = azurerm_search_service.aisearch.primary_key
    "SEARCH_INDEX_NAME" = "rag-finance-it"

    "TENANT_NAME"         = var.environment == "PROD" ? "rtlgroup.sharepoint.com" : "rtlgrouplab.sharepoint.com"
    "SHAREPOINT_BASE_URL" = var.environment == "PROD" ? "https://rtlgroup.sharepoint.com/sites/FinanceIT" : "https://rtlgrouplab.sharepoint.com/teams/RTLGroupIT"
  
    "SHAREPOINT_DRIVES" = var.environment == "PROD" ? jsonencode([
      { "site_path" : "/sites/FinanceIT", "site_name" : "FinanceIT", "drive_name" : "TRANS4M Training Materials" },
      { "site_path" : "/sites/FinanceIT", "site_name" : "FinanceIT", "drive_name" : "Preservation Hold Library" },
      { "site_path" : "/sites/FinanceIT", "site_name" : "FinanceIT", "drive_name" : "Group Finance Referenced Applications" },
      { "site_path" : "/sites/FinanceIT", "site_name" : "FinanceIT", "drive_name" : "GTRS Calendar / Newsletters" },
      { "site_path" : "/sites/FinanceIT", "site_name" : "FinanceIT", "drive_name" : "Compliance" }
      ]) : jsonencode([
      { "site_path" : "/teams/RTLGroupIT", "site_name" : "RTLGroupIT", "drive_name" : "Documents" },
      { "site_path" : "/teams/RTLGroupIT", "site_name" : "RTLGroupIT", "drive_name" : "Form Templates" },
      { "site_path" : "/teams/RTLGroupIT", "site_name" : "RTLGroupIT", "drive_name" : "Site Assets" },
      { "site_path" : "/teams/RTLGroupIT", "site_name" : "RTLGroupIT", "drive_name" : "Style Library" },
      { "site_path" : "/teams/RTLGroupIT", "site_name" : "RTLGroupIT", "drive_name" : "Site Pages" }
    ])
  }

  lifecycle {
    ignore_changes = [tags]
  }

}
