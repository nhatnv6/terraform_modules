output "id" {
  description = "identifier of specific Git credential"
  value       = databricks_git_credential.this[0].id
}