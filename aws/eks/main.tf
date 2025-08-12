module "eks" {
  source                                = "./modules"
  for_each                              = var.items

  create                                = try(each.value.create, var.defaults.create, true)
  cluster_name                          = try(each.value.cluster_name, var.defaults.cluster_name, null)
  cluster_version                       = try(each.value.cluster_version, var.defaults.cluster_version, null)
  create_iam_role                       = try(each.value.create_iam_role, var.defaults.create_iam_role, true)
  iam_role_use_name_prefix              = try(each.value.iam_role_use_name_prefix, var.defaults.iam_role_use_name_prefix, false)
  iam_role_arn                          = try(each.value.iam_role_arn, var.defaults.iam_role_arn, null)

  cluster_enabled_log_types             = try(each.value.cluster_enabled_log_types, var.defaults.cluster_enabled_log_types, [])
  cluster_endpoint_private_access       = try(each.value.cluster_endpoint_private_access, var.defaults.cluster_endpoint_private_access, true)
  cluster_endpoint_public_access        = try(each.value.cluster_endpoint_public_access, var.defaults.cluster_endpoint_public_access, false)
  cluster_endpoint_public_access_cidrs  = try(each.value.cluster_endpoint_public_access_cidrs, var.defaults.cluster_endpoint_public_access_cidrs, [])

  cluster_addons                        = try(each.value.cluster_addons, var.defaults.cluster_addons, {})

  # External encryption key
  cluster_encryption_config             = try(each.value.cluster_encryption_config, var.defaults.cluster_encryption_config, {})

  iam_role_additional_policies          = try(each.value.iam_role_additional_policies, var.defaults.iam_role_additional_policies, {})

  vpc_id                                = try(each.value.vpc_id, var.defaults.vpc_id, null)
  subnet_ids                            = try(each.value.subnet_ids, var.defaults.subnet_ids, [])
  control_plane_subnet_ids              = try(each.value.control_plane_subnet_ids, var.defaults.control_plane_subnet_ids, [])

  # Extend cluster security group rules
  create_cluster_security_group           = try(each.value.create_cluster_security_group, var.defaults.create_cluster_security_group, true)
  cluster_security_group_id               = try(each.value.cluster_security_group_id, var.defaults.cluster_security_group_id, null)
  cluster_additional_security_group_ids   = try(each.value.cluster_additional_security_group_ids, var.defaults.cluster_additional_security_group_ids, [])
  cluster_security_group_additional_rules = try(each.value.cluster_security_group_additional_rules, var.defaults.cluster_security_group_additional_rules, {})

  # Extend node-to-node security group rules
  create_node_security_group              = try(each.value.create_node_security_group, var.defaults.create_node_security_group, true)
  node_security_group_id                  = try(each.value.node_security_group_id, var.defaults.node_security_group_id, null)
  node_security_group_additional_rules    = try(each.value.node_security_group_additional_rules, var.defaults.node_security_group_additional_rules, {})

  # Self Managed Node Group(s)
  self_managed_node_group_defaults        = try(each.value.self_managed_node_group_defaults, var.defaults.self_managed_node_group_defaults, {})

  self_managed_node_groups                = try(each.value.self_managed_node_groups, var.defaults.self_managed_node_groups, {})

  # EKS Managed Node Group(s)
  eks_managed_node_group_defaults         = try(each.value.eks_managed_node_group_defaults, var.defaults.eks_managed_node_group_defaults, {})

  eks_managed_node_groups                 = try(each.value.eks_managed_node_groups, var.defaults.eks_managed_node_groups, {})

  # Fargate Profile(s)
  fargate_profiles                        = try(each.value.fargate_profiles, var.defaults.fargate_profiles, {})

  # Create a new cluster where both an identity provider and Fargate profile is created
  # will result in conflicts since only one can take place at a time
  # # OIDC Identity provider
  # cluster_identity_providers = {
  #   sts = {
  #     client_id = "sts.amazonaws.com"
  #   }
  # }

  # aws-auth configmap
  manage_aws_auth_configmap                        = try(each.value.manage_aws_auth_configmap, var.defaults.manage_aws_auth_configmap, true)

  aws_auth_node_iam_role_arns_non_windows          = try(each.value.aws_auth_node_iam_role_arns_non_windows, var.defaults.aws_auth_node_iam_role_arns_non_windows, [])
  aws_auth_fargate_profile_pod_execution_role_arns = try(each.value.aws_auth_fargate_profile_pod_execution_role_arns, var.defaults.aws_auth_fargate_profile_pod_execution_role_arns, [])

  aws_auth_roles                                   = try(each.value.aws_auth_roles, var.defaults.aws_auth_roles, [])

  aws_auth_users                                   = try(each.value.aws_auth_users, var.defaults.aws_auth_users, [])

  aws_auth_accounts                                = try(each.value.aws_auth_accounts, var.defaults.aws_auth_accounts, [])

  tags                                             = try(each.value.tags, var.defaults.tags, {})
}