output "id" {
  description = "Repo identifier"
  value       = databricks_repo.this[0].id
}

output "commit_hash" {
  description = "Hash of the HEAD commit at time of the last executed operation. It won't change if you manually perform pull operation via UI or API"
  value       = databricks_repo.this[0].commit_hash
}