resource "aws_lakeformation_permissions" "this" {
  count = var.create ? 1 : 0
  principal   = var.principal
  permissions = var.permissions
  catalog_resource = var.catalog_resource

  dynamic "data_location" {
    for_each = var.data_location == null ? [] : [var.data_location]
    content {
      arn = data_location.value.arn
      catalog_id = data_location.value.catalog_id
    }
  }

  dynamic "database" {
    for_each = var.database == null ? [] : [var.database]
    content {
      name = database.value.name
      catalog_id = database.value.catalog_id
    }
  }

  dynamic "lf_tag" {
    for_each = var.lf_tag == null ? [] : [var.lf_tag]
    content {
      key = lf_tag.value.key
      values = lf_tag.value.values
      catalog_id = lf_tag.value.catalog_id
    }
  }

  dynamic "lf_tag_policy" {
    for_each = var.lf_tag_policy == null ? [] : [var.lf_tag_policy]
    content {
      dynamic "expression" {
        for_each = var.lf_tag_policy.permissions == null ? [] : [var.lf_tag_policy.permissions]
        content {
          key = expression.value.key
          values = expression.value.values
        }
      }
      resource_type  = lf_tag_policy.value.resource_type
      catalog_id = lf_tag_policy.value.catalog_id
    }
  }

  dynamic "table" {
    for_each = var.table == null ? [] : [var.table]
    content {
      database_name = table.value.database_name
      wildcard = table.value.wildcard
      catalog_id = table.value.catalog_id
    }
  }

  dynamic "table_with_columns" {
    for_each = var.table_with_columns == null ? [] : [var.table_with_columns]
    content {
      column_names = table_with_columns.value.column_names
      database_name = table_with_columns.value.database_name
      name = table_with_columns.value.name
      wildcard = table_with_columns.value.wildcard
      excluded_column_names = table_with_columns.value.excluded_column_names
    }
  }
}
