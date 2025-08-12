output "id" {
  description = "Job id"
  value       = databricks_job.this[0].id
}

output "name" {
  description = "Job name"
  value       = databricks_job.this[0].name
}

output "url" {
  description = "Job url"
  value       = databricks_job.this[0].url
}