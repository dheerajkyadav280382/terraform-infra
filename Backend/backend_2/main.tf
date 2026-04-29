resource "azurerm_resource_group" "rg" {
  name       = "rg-b18g92"
  location   = "West Europe"
  managed_by = "terraform"

}

resource "azurerm_storage_account" "stg" {

  name                     = "stgb18g92"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}