module "lambda" {
  source                             = "./modules"
  for_each                           = var.items

  create                             = try(each.value.create, var.defaults.create, true)
  create_function                    = try(each.value.create_function, var.defaults.create_function, true)
  create_package                     = try(each.value.create_package, var.defaults.create_package, true)
  create_role                        = try(each.value.create_role, var.defaults.create_role, false)
  attach_cloudwatch_logs_policy      = try(each.value.attach_cloudwatch_logs_policy, var.defaults.attach_cloudwatch_logs_policy, false)
  attach_network_policy              = try(each.value.attach_network_policy, var.defaults.attach_network_policy, false)
  attach_tracing_policy              = try(each.value.attach_tracing_policy, var.defaults.attach_tracing_policy, false)
  attach_async_event_policy          = try(each.value.attach_async_event_policy, var.defaults.attach_async_event_policy, false)

  function_name                      = try(each.value.function_name, var.defaults.function_name, null)
  role_name                          = try(each.value.role_name, var.defaults.role_name, null)
  description                        = try(each.value.description, var.defaults.description, null)
  handler                            = try(each.value.handler, var.defaults.handler, null)
  memory_size                        = try(each.value.memory_size, var.defaults.memory_size, 128)
  reserved_concurrent_executions     = try(each.value.reserved_concurrent_executions, var.defaults.reserved_concurrent_executions, -1)
  timeout                            = try(each.value.timeout, var.defaults.timeout, 450)
  runtime                            = try(each.value.runtime, var.defaults.runtime, null)
  ephemeral_storage_size             = try(each.value.ephemeral_storage_size, var.defaults.ephemeral_storage_size, 512)
  architectures                      = try(each.value.architectures, var.defaults.architectures, [])
  publish                            = try(each.value.publish, var.defaults.publish, true)
  kms_key_arn                        = try(each.value.kms_key_arn, var.defaults.kms_key_arn, null)
  lambda_role                        = try(each.value.lambda_role, var.defaults.lambda_role, null)
  code_signing_config_arn            = try(each.value.code_signing_config_arn, var.defaults.code_signing_config_arn, null)
  replace_security_groups_on_destroy = try(each.value.replace_security_groups_on_destroy, var.defaults.replace_security_groups_on_destroy, false)
  replacement_security_group_ids     = try(each.value.replacement_security_group_ids, var.defaults.replacement_security_group_ids, [])

  package_type                       = try(each.value.package_type, var.defaults.package_type, "Zip")
  image_uri                          = try(each.value.image_uri, var.defaults.image_uri, null)

  store_on_s3                        = true
  s3_existing_package                = try(each.value.s3_existing_package, var.defaults.s3_existing_package, {})

  environment_variables              = try(each.value.environment_variables, var.defaults.environment_variables, {})

  # Dead letters
  attach_dead_letter_policy          = try(each.value.attach_dead_letter_policy, var.defaults.attach_dead_letter_policy, false)
  dead_letter_target_arn             = try(each.value.dead_letter_target_arn, var.defaults.dead_letter_target_arn, null)

  # Triggers
  allowed_triggers                   = try(each.value.allowed_triggers, var.defaults.allowed_triggers, {})

  # Lambda Function URL
  create_lambda_function_url         = try(each.value.create_lambda_function_url, var.defaults.create_lambda_function_url, false)
  authorization_type                 = try(each.value.authorization_type, var.defaults.authorization_type, null)
  cors                               = try(each.value.cors, var.defaults.cors, {})
  invoke_mode                        = try(each.value.invoke_mode, var.defaults.invoke_mode, null)

  # Additional policies
  assume_role_policy                 = try(each.value.assume_role_policy, var.defaults.assume_role_policy, null)
  attach_policies                    = try(each.value.attach_policies, var.defaults.attach_policies, false)
  policies                           = try(each.value.policies, var.defaults.policies, [])
  number_of_policies                 = length(each.value.policies)

  attach_policy_json                = try(each.value.attach_policy_json, var.defaults.attach_policy_json, false)
  policy_json                       = try(each.value.policy_json, var.defaults.policy_json, [])

  tags                               = try(each.value.tags, var.defaults.tags, {})

  layers = concat(
    [for name in each.value.layer_names: module.lambda_layer[name].lambda_layer_arn],
    try(each.value.exist_layer_arns, var.defaults.exist_layers, [])
  )
}

module "lambda_layer" {
  source = "./modules"

  for_each                           = var.layers
  create_layer                       = try(each.value.create_layer, var.defaults.layers.create_layer, true)

  layer_name                         = try(each.value.layer_name, var.defaults.layers.layer_name, null)
  description                        = try(each.value.description, var.defaults.layers.description, null)
  compatible_runtimes                = try(each.value.compatible_runtimes, var.defaults.layers.compatible_runtimes, [])

  store_on_s3                        = true
  s3_existing_package                = try(each.value.s3_existing_package, var.defaults.layers.s3_existing_package, {})
}