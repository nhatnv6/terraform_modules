output "arn" {
  description = "ARN for EC2 Instance Profile, that is registered with Databricks"
  value       = databricks_instance_profile.this[0].id
}