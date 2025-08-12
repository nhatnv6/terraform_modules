resource "databricks_git_credential" "this" {
  count = var.create ? 1 : 0
  git_username          = var.git_username
  git_provider          = var.git_provider
  personal_access_token = var.personal_access_token
  force                 = var.force
}