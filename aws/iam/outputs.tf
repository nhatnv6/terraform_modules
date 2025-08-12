output "roles" {
  value       = module.iam_role
}

output "attachments" {
  value       = module.iam_policy_attachment
}
