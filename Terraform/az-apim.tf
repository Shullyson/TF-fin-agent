resource "azurerm_api_management" "integration_apim" {
    name                = lower("apim-${var.project}-${var.environment}-${var.location_id}-01")
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  publisher_name      = "RTL Group S.A"
  publisher_email     = "dws@rtl.com"
  sku_name            = "Consumption_0" 
}