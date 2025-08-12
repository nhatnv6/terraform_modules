output "path" {
  description = "Path of directory on workspace"
  value       = databricks_directory.this[0].id
}

output "object_id" {
  description = "Unique identifier for a directory"
  value       = databricks_directory.this[0].object_id
}