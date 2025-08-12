output "iam_role_arn" {
  description = "ARN of IAM role"
  value       = try(aws_iam_role.this[0].arn, "")
}

output "iam_role_name" {
  description = "Name of IAM role"
  value       = try(aws_iam_role.this[0].name, "")
}

output "iam_role_path" {
  description = "Path of IAM role"
  value       = try(aws_iam_role.this[0].path, "")
}

output "iam_role_unique_id" {
  description = "Unique ID of IAM role"
  value       = try(aws_iam_role.this[0].unique_id, "")
}

output "instance_profile_id" {
  description = "Instance profile ID"
  value       = try(aws_iam_instance_profile.this[0].id, "")
}

output "instance_profile_arn" {
  description = "Instance profile ARN"
  value       = try(aws_iam_instance_profile.this[0].arn, "")
}