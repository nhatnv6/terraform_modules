output "id" {
  description = "Canonical unique identifier for the permissions"
  value       = databricks_permissions.this[0].id
}

output "object_type" {
  description = "Type of permissions"
  value       = databricks_permissions.this[0].object_type
}