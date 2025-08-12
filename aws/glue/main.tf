module "glue_job" {
  source                      = "./modules/glue_job"
  for_each                    = var.glues

  create_job                  = try(each.value.create_job, var.defaults.create_job, true)
  name                        = try(each.value.name, var.defaults.name, null)
  role_arn                    = try(each.value.role_arn, var.defaults.role_arn, null)
  security_configuration_name = try(each.value.security_configuration_name, var.defaults.security_configuration_name, null)
  glue_version                = try(each.value.glue_version, var.defaults.glue_version, null)

  number_of_workers           = try(each.value.number_of_workers, var.defaults.number_of_workers, null)
  worker_type                 = try(each.value.worker_type, var.defaults.worker_type, null)

  max_capacity                = try(each.value.max_capacity, var.defaults.max_capacity, null)
  execution_class             = try(each.value.execution_class, var.defaults.execution_class, "STANDARD")

  max_concurrent_runs         = try(each.value.max_concurrent_runs, var.defaults.max_concurrent_runs, 1)

  job_command_name            = try(each.value.job_command_name, var.defaults.job_command_name, "glueetl")
  script_location             = try(each.value.script_location, var.defaults.script_location, null)
  python_version              = try(each.value.python_version, var.defaults.python_version, "3")

  connections_ref_name        = try(each.value.connections_ref_name, var.defaults.connections_ref_name, null)
  default_arguments           = try(each.value.default_arguments, var.defaults.default_arguments, {})

  tags                        = try(each.value.tags, var.defaults.tags, {})
}

module "glue_connection" {
  source                      = "./modules/glue_connection"
  for_each                    = var.connections

  create_connection           = try(each.value.create_connection, var.defaults.connections.create_connection, true)
  name                        = try(each.value.name, var.defaults.connections.name, null)
  type                        = try(each.value.type, var.defaults.connections.type, "JDBC")
  availability_zone           = try(each.value.availability_zone, var.defaults.connections.availability_zone, null)
  security_group_id_list      = try(each.value.security_group_id_list, var.defaults.connections.security_group_id_list, [])
  subnet_id                   = try(each.value.subnet_id, var.defaults.connections.subnet_id, null)
  properties                  = try(each.value.properties, var.defaults.connections.properties, {})
}

module "glue_crawler" {
  source                 = "./modules/glue_crawler"
  for_each               = var.crawlers

  create                 = try(each.value.create_crawler, var.defaults.crawlers.create_crawler, true)
  database_name          = try(each.value.database_name, var.defaults.crawlers.database_name, null)
  crawler_name           = try(each.value.crawler_name, var.defaults.crawlers.crawler_name, null)
  crawler_description    = try(each.value.crawler_description, var.defaults.crawlers.crawler_description, null)
  role                   = try(each.value.role, var.defaults.crawlers.role, null)
  schedule               = try(each.value.schedule, var.defaults.crawlers.schedule, null)
  classifiers            = try(each.value.classifiers, var.defaults.crawlers.classifiers, [])
  configuration          = try(each.value.configuration, var.defaults.crawlers.configuration, null)
  security_configuration = try(each.value.security_configuration, var.defaults.crawlers.security_configuration, null)
  table_prefix           = try(each.value.table_prefix, var.defaults.crawlers.table_prefix, null)
  catalog_target         = try(each.value.catalog_target, var.defaults.crawlers.catalog_target, {})
  dynamodb_target        = try(each.value.dynamodb_target, var.defaults.crawlers.dynamodb_target, [])
  jdbc_target            = try(each.value.jdbc_target, var.defaults.crawlers.jdbc_target, [])
  mongodb_target         = try(each.value.mongodb_target, var.defaults.crawlers.mongodb_target, [])
  s3_target              = try(each.value.s3_target, var.defaults.crawlers.s3_target, [])
  lineage_configuration  = try(each.value.lineage_configuration, var.defaults.crawlers.lineage_configuration, {})
  schema_change_policy   = try(each.value.schema_change_policy, var.defaults.crawlers.schema_change_policy, {})
  recrawl_policy         = try(each.value.recrawl_policy, var.defaults.crawlers.recrawl_policy, {})
  tags                   = try(each.value.tags, var.defaults.crawlers.tags, {})
}

module "glue_security_configuration" {
  source                        = "./modules/glue_security_configuration"
  for_each                      = var.security_configurations

  create                        = try(each.value.create_security_configuration, var.defaults.security_configurations.create_security_configuration, true)
  name                          = try(each.value.name, var.defaults.security_configurations.name, null)
  cloudwatch_encryption_mode    = try(each.value.cloudwatch_encryption_mode, var.defaults.security_configurations.cloudwatch_encryption_mode, null)
  job_bookmarks_encryption_mode = try(each.value.job_bookmarks_encryption_mode, var.defaults.security_configurations.job_bookmarks_encryption_mode, null)
  kms_key_arn                   = try(each.value.kms_key_arn, var.defaults.security_configurations.kms_key_arn, null)
  s3_encryption_mode            = try(each.value.s3_encryption_mode, var.defaults.security_configurations.s3_encryption_mode, null)
}

module "glue_catalog_database" {
  source                          = "./modules/glue_catalog_database"
  for_each                        = var.catalog_databases

  create                          = try(each.value.create_database, var.defaults.catalog_databases.create_database, true)
  name                            = try(each.value.name, var.defaults.catalog_databases.name, null)
  catalog_id                      = try(each.value.catalog_id, var.defaults.catalog_databases.catalog_id, null)
  description                     = try(each.value.description, var.defaults.catalog_databases.description, null)
  location_uri                    = try(each.value.location_uri, var.defaults.catalog_databases.location_uri, null)
  parameters                      = try(each.value.parameters, var.defaults.catalog_databases.parameters, null)
  tags                            = try(each.value.tags, var.defaults.tags.parameters, {})
}