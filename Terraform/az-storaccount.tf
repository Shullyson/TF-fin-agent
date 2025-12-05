resource "azurerm_storage_account" "storage" {
  name                     = substr(lower(replace("stfinitagent${var.environment}weu1", "-", "")),0,24)
  location                 = "west europe"
  resource_group_name      = data.azurerm_resource_group.rg.name
  account_tier             = "Standard"
  account_replication_type = "LRS"
}


resource "azurerm_storage_account" "storage_function" {
  name                     = substr(lower(replace("stfinitagent${var.environment}funcweu1", "-", "")),0,24)
  resource_group_name      = data.azurerm_resource_group.rg.name
  location                 = data.azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind = "StorageV2"
}