output "account_name" { value = azurerm_storage_account.example.name }
output "primary_blob_endpoint" { value = azurerm_storage_account.example.primary_blob_endpoint }
output "primary_connection_string" {
  value     = azurerm_storage_account.example.primary_connection_string
  sensitive = true
}

# The function-app modules take the storage account by ID, not by name
# (single-linux-function-app declares storage_accountid and has its storage_name
# variable commented out), so the DAG had no way to wire them: the account
# published only its name.
output "account_id" {
  description = "Resource ID of the storage account."
  value       = azurerm_storage_account.example.id
}
