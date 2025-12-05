resource "azurerm_storage_account" "storage" {
  name                     = substr(lower(replace("st${var.project}${var.environment}${var.location_id}data", "-", "")), 0, 24)
  location                 = data.azurerm_resource_group.rg.location
  resource_group_name      = data.azurerm_resource_group.rg.name
  account_tier             = "Standard"
  account_replication_type = "LRS"
}


resource "azurerm_storage_account" "storage_function" {
  name                     = substr(lower(replace("st${var.project}${var.environment}${var.location_id}func", "-", "")), 0, 24)
  resource_group_name      = data.azurerm_resource_group.rg.name
  location                 = data.azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind = "StorageV2"
}