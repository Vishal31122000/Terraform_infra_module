terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "61df983c-f09b-4f84-9517-c840bb51fe29"
  tenant_id       = "d8834ae8-5b22-4f60-b45a-226c603e0c64"
}