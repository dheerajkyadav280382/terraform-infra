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
