output "id" {
  description = "Canonical unique identifier for the cluster"
  value       = databricks_cluster.this[0].id
}

output "default_tags" {
  description = "Tags that are added"
  value       = databricks_cluster.this[0].default_tags
}

output "state" {
  description = "State of the cluster"
  value       = databricks_cluster.this[0].state
}