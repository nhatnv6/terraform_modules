module "storage_account" {
  source                             = "./modules"
  for_each                           = var.items

  name                               = try(each.value.name, var.defaults.name, null)
  location                           = try(each.value.location, var.defaults.location, null)
  resource_group_name                = try(each.value.resource_group_name, var.defaults.resource_group_name, null)
  account_kind                       = try(each.value.account_kind, var.defaults.account_kind, null)
  account_replication_type           = try(each.value.account_replication_type, var.defaults.account_replication_type, null)
  account_tier                       = try(each.value.account_tier, var.defaults.account_tier, null)
  azure_files_authentication         = try(each.value.azure_files_authentication, var.defaults.azure_files_authentication, null)
  blob_properties                    = try(each.value.blob_properties, var.defaults.blob_properties, null)
  containers                         = try(each.value.containers, var.defaults.containers, null)
  https_traffic_only_enabled         = try(each.value.https_traffic_only_enabled, var.defaults.https_traffic_only_enabled, null)
  is_hns_enabled                     = try(each.value.is_hns_enabled, var.defaults.is_hns_enabled, null)
  managed_identities                 = try(each.value.managed_identities, var.defaults.managed_identities, null)
  min_tls_version                    = try(each.value.min_tls_version, var.defaults.min_tls_version, null)
  network_rules                      = try(each.value.network_rules, var.defaults.network_rules, null)
  public_network_access_enabled      = try(each.value.public_network_access_enabled, var.defaults.public_network_access_enabled, null)
  role_assignments                   = try(each.value.role_assignments, var.defaults.role_assignments, null)
  shared_access_key_enabled          = try(each.value.shared_access_key_enabled, var.defaults.shared_access_key_enabled, null)
  customer_managed_key               = try(each.value.customer_managed_key, var.defaults.customer_managed_key, null)
  storage_data_lake_gen2_filesystems = try(each.value.storage_data_lake_gen2_filesystems, var.defaults.storage_data_lake_gen2_filesystems, null)
  storage_management_policy_rule     = try(each.value.storage_management_policy_rule, var.defaults.storage_management_policy_rule, null)
  private_endpoints                  = try(each.value.private_endpoints, var.defaults.private_endpoints, null)
  tags                               = try(each.value.tags, var.defaults.tags, {})
}