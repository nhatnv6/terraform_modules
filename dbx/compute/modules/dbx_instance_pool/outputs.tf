output "id" {
  description = "Canonical unique identifier for the instance pool"
  value       = databricks_instance_pool.this[0].id
}