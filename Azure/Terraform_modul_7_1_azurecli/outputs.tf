output "storage_account" {
  value = azurerm_storage_account.sa.name
}
output "folder_url" {
  value = azurerm_storage_blob.folder.url
}
