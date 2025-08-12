module "dbx_instance_pool" {
  source                                = "./modules/dbx_instance_pool"
  for_each                              = var.pools

  create                                = try(each.value.create, var.defaults.create, true)
  instance_pool_name                    = try(each.value.instance_pool_name, var.defaults.instance_pool_name, null)
  min_idle_instances                    = try(each.value.min_idle_instances, var.defaults.min_idle_instances, null)
  max_capacity                          = try(each.value.max_capacity, var.defaults.max_capacity, null)
  idle_instance_autotermination_minutes = try(each.value.idle_instance_autotermination_minutes, var.defaults.idle_instance_autotermination_minutes, null)
  node_type_id                          = try(each.value.node_type_id, var.defaults.node_type_id, null)
  custom_tags                           = try(each.value.custom_tags, var.defaults.custom_tags, null)
  enable_elastic_disk                   = try(each.value.enable_elastic_disk, var.defaults.enable_elastic_disk, null)
  preloaded_spark_versions              = try(each.value.preloaded_spark_versions, var.defaults.preloaded_spark_versions, null)
  aws_attributes                        = try(each.value.aws_attributes, var.defaults.aws_attributes, null)
  disk_spec                             = try(each.value.disk_spec, var.defaults.disk_spec, null)
  preloaded_docker_image                = try(each.value.preloaded_docker_image, var.defaults.preloaded_docker_image, null)
}

module "dbx_cluster" {
  source                                = "./modules/dbx_cluster"
  for_each                              = var.clusters

  create                                = try(each.value.create, var.defaults.create, true)
  spark_version                         = try(each.value.spark_version, var.defaults.spark_version, null)
  cluster_name                          = try(each.value.cluster_name, var.defaults.cluster_name, null)
  num_workers                           = try(each.value.num_workers, var.defaults.num_workers, null)
  runtime_engine                        = try(each.value.runtime_engine, var.defaults.runtime_engine, null)
  driver_node_type_id                   = try(each.value.driver_node_type_id, var.defaults.driver_node_type_id, null)
  node_type_id                          = try(each.value.node_type_id, var.defaults.node_type_id, null)
  instance_pool_id                      = try(each.value.instance_pool_id, var.defaults.instance_pool_id, null)
  driver_instance_pool_id               = try(each.value.driver_instance_pool_id, var.defaults.driver_instance_pool_id, null)
  policy_id                             = try(each.value.policy_id, var.defaults.policy_id, null)
  apply_policy_default_values           = try(each.value.apply_policy_default_values, var.defaults.apply_policy_default_values, null)
  autotermination_minutes               = try(each.value.autotermination_minutes, var.defaults.autotermination_minutes, null)
  enable_elastic_disk                   = try(each.value.enable_elastic_disk, var.defaults.enable_elastic_disk, null)
  enable_local_disk_encryption          = try(each.value.enable_local_disk_encryption, var.defaults.enable_local_disk_encryption, null)
  data_security_mode                    = try(each.value.data_security_mode, var.defaults.data_security_mode, null)
  single_user_name                      = try(each.value.single_user_name, var.defaults.single_user_name, null)
  idempotency_token                     = try(each.value.idempotency_token, var.defaults.idempotency_token, null)
  ssh_public_keys                       = try(each.value.ssh_public_keys, var.defaults.ssh_public_keys, null)
  spark_env_vars                        = try(each.value.spark_env_vars, var.defaults.spark_env_vars, null)
  custom_tags                           = try(each.value.custom_tags, var.defaults.custom_tags, null)
  spark_conf                            = try(each.value.spark_conf, var.defaults.spark_conf, null)
  autoscale                             = try(each.value.autoscale, var.defaults.autoscale, null)
  cluster_log_conf                      = try(each.value.cluster_log_conf, var.defaults.cluster_log_conf, null)
  init_scripts                          = try(each.value.init_scripts, var.defaults.init_scripts, null)
  aws_attributes                        = try(each.value.aws_attributes, var.defaults.aws_attributes, null)
  docker_image                          = try(each.value.docker_image, var.defaults.docker_image, null)
  library                               = try(each.value.library, var.defaults.library, null)
}

module "dbx_cluster_permission" {
  source                     = "../permission/modules"
  for_each                   = nonsensitive(var.clusters)

  create                     = true
  cluster_id                 = module.dbx_cluster[each.value.name].id
  access_control             = try(each.value.permissions, var.defaults.permissions, null)
}