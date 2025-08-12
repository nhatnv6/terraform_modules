output "policy_id" {
  value       = try(aws_iam_policy_attachment.this[0].id, "")
}

output "attachment_name" {
  value       = try(aws_iam_policy_attachment.this[0].name, "")
}