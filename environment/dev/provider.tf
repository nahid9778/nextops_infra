terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.73.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "backend-rg"
    storage_account_name = "backendstorage2002"
    container_name       = "tfstate"
    key                  = "backup.tfstate"
  }
}

provider "azurerm" {
  features {}
}
