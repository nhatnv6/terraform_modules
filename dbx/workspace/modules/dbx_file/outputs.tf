output "path" {
  description = "Path of workspace file"
  value       = databricks_workspace_file.this[0].id
}

output "url" {
  description = "Routable URL of the workspace file"
  value       = databricks_workspace_file.this[0].url
}

output "object_id" {
  description = "Unique identifier for a workspace file"
  value       = databricks_workspace_file.this[0].object_id
}