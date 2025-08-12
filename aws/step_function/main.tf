module "step_function" {
  source                    = "./modules"
  for_each                  = var.items

  create                    = try(each.value.create, var.defaults.create, true)
  name                      = try(each.value.name, var.defaults.name, null)
  role_arn                  = try(each.value.role_arn, var.defaults.role_arn, null)
  definition                = try(each.value.definition, var.defaults.definition, null)

  logging_configuration     = try(each.value.logging_configuration, var.defaults.logging_configuration, {})

  enable_xray_tracing       = try(each.value.enable_xray_tracing, var.defaults.enable_xray_tracing, false)

  type                      = try(each.value.type, var.defaults.type, "STANDARD")

  # Cloudwatch
  create_log_group          = try(each.value.create_log_group, var.defaults.create_log_group, true)
  cloudwatch_log_group_name = try(each.value.cloudwatch_log_group_name, var.defaults.cloudwatch_log_group_name, null)

  tags                      = try(each.value.tags, var.defaults.tags, {})
}