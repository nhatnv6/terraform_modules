resource "databricks_workspace_file" "this" {
  count = var.create ? 1 : 0
  path = var.path
  source = var.file_source
  content_base64 = var.content_base64
}