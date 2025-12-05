resource "azurerm_service_plan" "asp" {
  name                = lower("asp-${var.project}-${var.environment}-${var.location_id}-01")
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  os_type             = "Linux"
  sku_name            = "Y1"
}
