resource "azurerm_key_vault" "kv" {
  name                       = "sages-kv-tf-modul7-przemek"
  location                   = data.azurerm_resource_group.rg.location
  resource_group_name        = data.azurerm_resource_group.rg.name
  tenant_id                  = data.azurerm_client_config.me.tenant_id
  sku_name                   = "standard"
  rbac_authorization_enabled = true
  soft_delete_retention_days = 7
  purge_protection_enabled   = false
}

# resource "azurerm_role_assignment" "me" {
#   scope                = azurerm_key_vault.kv.id
#   role_definition_name = "Key Vault Secrets Officer"
#   principal_id         = data.azurerm_client_config.me.object_id
# }

# resource "azurerm_key_vault_secret" "s" {
#   name         = "storage-endpoint"
#   value        = data.azurerm_storage_account.sa.primary_blob_endpoint
#   key_vault_id = azurerm_key_vault.kv.id
#   depends_on   = [azurerm_role_assignment.me]
# }

resource "azurerm_user_assigned_identity" "app" {
  name                = "id-lab-app"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
}

# resource "azurerm_role_assignment" "kv_read" {
#   scope                = azurerm_key_vault.kv.id
#   role_definition_name = "Key Vault Secrets User"
#   principal_id         = azurerm_user_assigned_identity.app.principal_id
# }

# resource "azurerm_role_assignment" "sa_read" {
#   scope                = data.azurerm_storage_account.sa.id
#   role_definition_name = "Storage Blob Data Reader"
#   principal_id         = azurerm_user_assigned_identity.app.principal_id
# }
