module "secrets_manager" {
  source                         = "./modules"
  for_each                       = var.items

  create_secret                  = try(each.value.create_secret, var.defaults.create_secret, true)
  automatically_after_days       = try(each.value.automatically_after_days, var.defaults.automatically_after_days, 0)
  description                    = try(each.value.description, var.defaults.description, null)
  force_overwrite_replica_secret = try(each.value.force_overwrite_replica_secret, var.defaults.force_overwrite_replica_secret, true)
  kms_key_arn                    = try(each.value.kms_key_arn, var.defaults.kms_key_arn, null)
  name                           = try(each.value.name, var.defaults.name, null)
  name_prefix                    = try(each.value.name_prefix, var.defaults.name_prefix, null)
  policy                         = try(each.value.policy, var.defaults.policy, null)
  recovery_window_in_days        = try(each.value.recovery_window_in_days, var.defaults.recovery_window_in_days, 30)
  replica                        = try(each.value.replica, var.defaults.replica, {})
  rotation_lambda_arn            = try(each.value.rotation_lambda_arn, var.defaults.rotation_lambda_arn, null)
  secret_binary                  = try(each.value.secret_binary, var.defaults.secret_binary, null)
  secret_string                  = try(each.value.secret_string, var.defaults.secret_string, null)
  tags                           = try(each.value.tags, var.defaults.tags, {})
}