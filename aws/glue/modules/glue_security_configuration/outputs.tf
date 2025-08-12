output "name" {
  description = "Glue crawler name"
  value       = aws_glue_security_configuration.this[0].name
}