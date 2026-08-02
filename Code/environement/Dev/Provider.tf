terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.65.0"
    }
  }
}

provider "azurerm" {
  features {}
  #   subscription_id = "f8ef43aa-34bb-4791-b2ed-50d415215ac5"
}
