terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.64.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rgstateb18g92"
    storage_account_name = "b18g92backend123"
    container_name       = "cntb18g92"
    key                  = "b18g92.tfstate"
  }
}

provider "azurerm" {
  features {}
}



resource "azurerm_storage_account" "stg" {

  name                     = "stgb18g92"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_account" "stg1" {

  name                     = "stgb18g92_1"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}