resource "databricks_repo" "this" {
  count = var.create ? 1 : 0
  url = var.url
  git_provider = var.git_provider
  path = var.path
  branch = var.branch
  tag = var.tag

  dynamic "sparse_checkout" {
    for_each = var.sparse_checkout == null ? []: [var.sparse_checkout]
    content {
      patterns = sparse_checkout.value.patterns
    }
  }
}