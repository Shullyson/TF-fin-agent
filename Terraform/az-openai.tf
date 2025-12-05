resource "azurerm_cognitive_account" "openai" {
  name                  = lower("oai-${var.project}-${var.environment}-${var.location_id}-01")
  location              = data.azurerm_resource_group.rg.location
  resource_group_name   = data.azurerm_resource_group.rg.name
  kind                  = "OpenAI"
  sku_name              = "S0"
  custom_subdomain_name = lower("oai-${var.project}-${var.environment}-${var.location_id}-01")
}

resource "azurerm_cognitive_deployment" "openai_model" {
  name                 = "text-embedding-3-small"
  cognitive_account_id = azurerm_cognitive_account.openai.id

  model {
    format = "OpenAI"
    name   = "text-embedding-3-small"
  }

  sku {
    name     = "GlobalStandard"
    capacity = 250
  }
}

resource "azurerm_cognitive_deployment" "openai_model_GPT4" {
  name                 = "gpt-4o"
  cognitive_account_id = azurerm_cognitive_account.openai.id

  model {
    format = "OpenAI"
    name   = "gpt-4o"
  }

  sku {
    name     = "GlobalStandard"
    capacity = 250
  }
}