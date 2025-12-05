resource "azurerm_application_insights" "insight" {
  name                = lower("appi-${var.project}-${var.environment}-${var.location_id}-01")
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  application_type    = "web"
}