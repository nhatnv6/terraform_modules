output "pipeline_name" {
  description = "Project name"
  value       = join("", aws_codepipeline.default.*.name)
}

output "pipeline_arn" {
  description = "Project arn"
  value       = join("", aws_codepipeline.default.*.arn)
}