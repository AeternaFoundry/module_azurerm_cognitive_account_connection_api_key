output "cognitive_account_connection_api_keys_id" {
  description = "Map of id values across all cognitive_account_connection_api_keys, keyed the same as var.cognitive_account_connection_api_keys except keys with no id are omitted"
  value       = { for k, v in azurerm_cognitive_account_connection_api_key.cognitive_account_connection_api_keys : k => v.id if v.id != null && length(v.id) > 0 }
}
output "cognitive_account_connection_api_keys_api_key" {
  description = "Map of api_key values across all cognitive_account_connection_api_keys, keyed the same as var.cognitive_account_connection_api_keys except keys with no api_key are omitted"
  value       = { for k, v in azurerm_cognitive_account_connection_api_key.cognitive_account_connection_api_keys : k => v.api_key if v.api_key != null && length(v.api_key) > 0 }
  sensitive   = true
}
output "cognitive_account_connection_api_keys_category" {
  description = "Map of category values across all cognitive_account_connection_api_keys, keyed the same as var.cognitive_account_connection_api_keys except keys with no category are omitted"
  value       = { for k, v in azurerm_cognitive_account_connection_api_key.cognitive_account_connection_api_keys : k => v.category if v.category != null && length(v.category) > 0 }
}
output "cognitive_account_connection_api_keys_cognitive_account_id" {
  description = "Map of cognitive_account_id values across all cognitive_account_connection_api_keys, keyed the same as var.cognitive_account_connection_api_keys except keys with no cognitive_account_id are omitted"
  value       = { for k, v in azurerm_cognitive_account_connection_api_key.cognitive_account_connection_api_keys : k => v.cognitive_account_id if v.cognitive_account_id != null && length(v.cognitive_account_id) > 0 }
}
output "cognitive_account_connection_api_keys_metadata" {
  description = "Map of metadata values across all cognitive_account_connection_api_keys, keyed the same as var.cognitive_account_connection_api_keys except keys with no metadata are omitted"
  value       = { for k, v in azurerm_cognitive_account_connection_api_key.cognitive_account_connection_api_keys : k => v.metadata if v.metadata != null && length(v.metadata) > 0 }
}
output "cognitive_account_connection_api_keys_name" {
  description = "Map of name values across all cognitive_account_connection_api_keys, keyed the same as var.cognitive_account_connection_api_keys except keys with no name are omitted"
  value       = { for k, v in azurerm_cognitive_account_connection_api_key.cognitive_account_connection_api_keys : k => v.name if v.name != null && length(v.name) > 0 }
}
output "cognitive_account_connection_api_keys_target" {
  description = "Map of target values across all cognitive_account_connection_api_keys, keyed the same as var.cognitive_account_connection_api_keys except keys with no target are omitted"
  value       = { for k, v in azurerm_cognitive_account_connection_api_key.cognitive_account_connection_api_keys : k => v.target if v.target != null && length(v.target) > 0 }
}

