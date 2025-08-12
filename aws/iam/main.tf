module "iam_role" {
  source                  = "./modules/role"
  for_each                = var.roles

  create_role             = try(each.value.create_role, var.defaults.create_role, true)
  role_name               = try(each.value.role_name, var.defaults.role_name, null)
  force_detach_policies   = try(each.value.force_detach_policies, var.defaults.force_detach_policies, true)
  assume_role_policy      = try(each.value.assume_role_policy, var.defaults.assume_role_policy, null)

  // Managed policy
  create_policy           = try(each.value.create_policy, var.defaults.create_policy, true)
  policy_name             = try(each.value.managed_policy.name, var.defaults.policy_name, null)
  policy                  = try(each.value.managed_policy.policy, var.defaults.policy, null)

  // Additional policies
  custom_policy_arns      = try(each.value.custom_policy_arns, var.defaults.custom_policy_arns, [])
  tags                    = try(each.value.tags, var.defaults.tags, {})

  // Instance profile
  create_instance_profile = try(each.value.create_instance_profile, var.defaults.create_instance_profile, false)
  instance_profile_name   = try(each.value.instance_profile_name, var.defaults.instance_profile_name, null)
}

module "iam_policy_attachment" {
  source                   = "./modules/attachment"
  for_each                 = var.attachments

  create_policy_attachment = try(each.value.create_policy_attachment, var.defaults.create_policy_attachment, true)
  policy_attachment_name   = try(each.value.policy_attachment_name, var.defaults.policy_attachment_name, null)
  attached_role_names      = try(each.value.attached_role_names, var.defaults.attached_role_names, [])
  attached_user_names      = try(each.value.attached_user_names, var.defaults.attached_user_names, [])
  attached_group_names     = try(each.value.attached_group_names, var.defaults.attached_group_names, [])

  policy_name             = try(each.value.managed_policy.name, var.defaults.policy_name, null)
  policy                  = try(each.value.managed_policy.policy, var.defaults.policy, null)

  tags                    = try(each.value.tags, var.defaults.tags, {})
}