terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.0.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "my-rg"
    storage_account_name = "tfstate554815"
    container_name       = "mycontainer"
    key                  = "dev.terraform.tfstate"
  }
}


provider "azurerm" {
  features {}
  subscription_id = "fbb258e2-cd4d-4bd2-9c7d-a04b5cf93aaa"
}