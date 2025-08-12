resource "databricks_instance_profile" "this" {
  count = var.create ? 1 : 0
  instance_profile_arn = var.instance_profile_arn
  iam_role_arn = var.iam_role_arn
  is_meta_instance_profile = var.is_meta_instance_profile
  skip_validation = var.skip_validation
}