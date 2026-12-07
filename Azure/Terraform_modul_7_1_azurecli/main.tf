resource "random_string" "sfx" {
  length  = 5
  upper   = false
  special = false
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-sages-lab-tf-modul7-przemek"
  location = var.location
}

resource "azurerm_storage_account" "sa" {
  name                     = "stlab${random_string.sfx.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
}

resource "azurerm_storage_container" "data" {
  name                  = "dane"
  storage_account_id    = azurerm_storage_account.sa.id
  container_access_type = "private"
}

resource "azurerm_storage_blob" "folder" {
  name                 = "raw/readme.txt"
  storage_container_id = azurerm_storage_container.data.id
  type                 = "Block"
  source_content       = "Folder raw/"
}

