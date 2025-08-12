resource "aws_glue_catalog_database" "this" {
  count = var.create ? 1 : 0
  name = var.name
  catalog_id = var.catalog_id
  description = var.description
  location_uri = var.location_uri
  parameters = var.parameters
  tags = var.tags

  lifecycle {
    prevent_destroy = true
  }
}