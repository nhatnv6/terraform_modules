output "secret_id" {
  value       = try(aws_secretsmanager_secret.this[0].id, "")
}

output "secret_arn" {
  value       = try(aws_secretsmanager_secret.this[0].arn, "")
}

output "rotate_secret_id" {
  value       = try(aws_secretsmanager_secret_rotation.this[0].id, "")
}
