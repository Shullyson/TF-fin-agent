resource "azurerm_search_service" "aisearch" {
  name                = lower("srch-${var.project}-${var.environment}-${var.location_id}-01")
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  sku                 = "basic"

  local_authentication_enabled = true
  authentication_failure_mode  = "http403"
}
