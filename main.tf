terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "~> 4.64.0"
        }
    }
      backend "azurerm" {
      resource_group_name  = "tfstate_rg"
      storage_account_name = "terraformcodesa29982"
      container_name       = "tfstate"
      key                  = "dev.terraform.tfstate"
  }
    required_version = ">=1.9.0"
}

provider "azurerm" {
    features{

    }
  
}

variable "environment" {
  type = string
  description = "the environment type"
  default = "staging"
}

resource "azurerm_resource_group" "main-rg" {
  name     = "storagerg1"
  location = "France Central"
}

resource "azurerm_storage_account" "main-storageacc" {
  name                     = "tosinlegalsa1"
  resource_group_name      = azurerm_resource_group.main-rg.name
  location                 = azurerm_resource_group.main-rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = var.environment
  }
}

output "storage_account_name" {
  value = azurerm_storage_account.main-storageacc.name
}