resource "databricks_directory" "this" {
  count = var.create ? 1 : 0
  path = var.path
  delete_recursive = var.delete_recursive
}