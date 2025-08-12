output "resource_group_id" {
  description = "ID of the resource group"
  value       = try(azurerm_resource_group.this[0].id, "")
}