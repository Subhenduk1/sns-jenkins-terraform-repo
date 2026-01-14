terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "sns-terraform-rg1"
    storage_account_name = "snsstrgaccnttrfm"
    container_name       = "sns-trfm-blob"
    key                  = "sns-jenkins-demo-v2.tfstate"
  }
}
provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id
}
resource "azurerm_resource_group" "rg" {
  name     = "sns-JenkinsTerraformRG2"
  location = "East US"
}
resource "azurerm_virtual_network" "vnet" {
  name                = "sns-JenkinsVNet"
  address_space       = ["10.10.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}