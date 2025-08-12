module "kms" {
  source                   = "./modules"
  for_each                 = var.items

  create                   = try(each.value.create, var.defaults.create, true)
  customer_master_key_spec = try(each.value.customer_master_key_spec, var.defaults.customer_master_key_spec, "SYMMETRIC_DEFAULT")
  deletion_window_in_days  = try(each.value.deletion_window_in_days, var.defaults.deletion_window_in_days, 7)
  description              = try(each.value.description, var.defaults.description, null)
  enable_key_rotation      = try(each.value.enable_key_rotation, var.defaults.enable_key_rotation, true)
  is_enabled               = try(each.value.is_enabled, var.defaults.is_enabled, true)
  key_usage                = try(each.value.key_usage, var.defaults.key_usage, "ENCRYPT_DECRYPT")
  multi_region             = try(each.value.multi_region, var.defaults.multi_region, true)
  policy                   = try(each.value.policy, var.defaults.policy, null)

  # Aliases
  aliases                  = try(each.value.aliases, var.defaults.aliases, [])
  aliases_use_name_prefix  = try(each.value.aliases_use_name_prefix, var.defaults.aliases_use_name_prefix, false)

  # Grants
  grants                   = try(each.value.grants, var.defaults.grants, {})

  tags                     = try(each.value.tags, var.defaults.tags, {})
}