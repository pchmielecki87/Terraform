provider "azurerm" {
  features {}
}

variable "storage_account_name" { type = string } #stlabeydcp
# variable "kv_name" { type = string }

data "azurerm_client_config" "me" {}

data "azurerm_resource_group" "rg" {
  name = "rg-sages-lab-tf-modul7"
}

data "azurerm_storage_account" "sa" {
  name                = var.storage_account_name
  resource_group_name = data.azurerm_resource_group.rg.name
}
