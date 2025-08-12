module "dbx_instance_profile" {
  source                    = "./modules"
  for_each                  = var.items

  create                    = try(each.value.create, var.defaults.create, true)
  instance_profile_arn      = try(each.value.instance_profile_arn, var.defaults.instance_profile_arn, null)
  iam_role_arn              = try(each.value.iam_role_arn, var.defaults.iam_role_arn, null)
  is_meta_instance_profile  = try(each.value.is_meta_instance_profile, var.defaults.is_meta_instance_profile, null)
  skip_validation           = try(each.value.skip_validation, var.defaults.skip_validation, null)
}