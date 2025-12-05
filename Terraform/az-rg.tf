data "azurerm_resource_group" "rg" {
  name = lower("rg-${var.project}-${var.environment}")
}