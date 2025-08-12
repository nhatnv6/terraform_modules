output "lakeformation_resource_arn" {
  value       = try(aws_lakeformation_resource.this[0].arn, "")
}