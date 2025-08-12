output "id" {
  description = "Glue crawler ID"
  value       = aws_glue_crawler.this[0].id
}

output "name" {
  description = "Glue crawler name"
  value       = aws_glue_crawler.this[0].name
}

output "arn" {
  description = "Glue crawler ARN"
  value       = aws_glue_crawler.this[0].arn
}