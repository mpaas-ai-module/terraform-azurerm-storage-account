output "account_name" { value = azurerm_storage_account.example.name }
output "primary_blob_endpoint" { value = azurerm_storage_account.example.primary_blob_endpoint }
output "primary_connection_string" {
  value     = azurerm_storage_account.example.primary_connection_string
  sensitive = true
}
