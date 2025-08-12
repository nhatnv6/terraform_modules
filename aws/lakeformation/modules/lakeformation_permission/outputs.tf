output "lakeformation_permission_id" {
  value       = try(aws_lakeformation_permissions.this[0].id, "")
}

output "lakeformation_permissions" {
  value       = try(aws_lakeformation_permissions.this[0].permissions, "")
}

output "lakeformation_permissions_table" {
  value       = try(aws_lakeformation_permissions.this[0].table, "")
}

output "lakeformation_permissions_principal" {
  value       = try(aws_lakeformation_permissions.this[0].principal, "")
}