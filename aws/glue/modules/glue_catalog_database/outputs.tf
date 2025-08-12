output "id" {
  description = "Glue catalog ID"
  value       = aws_glue_catalog_database.this[0].id
}

output "name" {
  description = "Glue catalog name"
  value       = aws_glue_catalog_database.this[0].name
}

output "arn" {
  description = "Glue catalog ARN"
  value       = aws_glue_catalog_database.this[0].arn
}