module "lakeformation_resource" {
  source = "./modules/lakeformation_resource"

  for_each = var.resources

  create   = try(each.value.create, var.defaults.create, true)
  arn      = try(each.value.arn, var.defaults.arn, null)
  role_arn = try(each.value.role_arn, var.defaults.role_arn, null)
}

module "lakeformation_permission" {
  source = "./modules/lakeformation_permission"

  for_each           = var.permissions

  create             = try(each.value.create, var.defaults.create, true)
  principal          = try(each.value.principal, var.defaults.principal, null)
  permissions        = try(each.value.permissions, var.defaults.permissions, [])
  catalog_resource   = try(each.value.catalog_resource, var.defaults.catalog_resource, null)
  data_location      = try(each.value.data_location, var.defaults.data_location, null)
  database           = try(each.value.database, var.defaults.database, null)
  lf_tag             = try(each.value.lf_tag, var.defaults.lf_tag, null)
  lf_tag_policy      = try(each.value.lf_tag_policy, var.defaults.lf_tag_policy, null)
  table              = try(each.value.table, var.defaults.table, null)
  table_with_columns = try(each.value.table_with_columns, var.defaults.table_with_columns, null)
}
