module "code_pipeline" {
  source                                = "./modules/code_pipeline"
  for_each                              = var.code_pipelines

  create                                = try(each.value.create, var.defaults.create, true)
  codecommit_repo_name                  = try(each.value.codecommit_repo_name, var.defaults.codecommit_repo_name, null)
  codecommit_description                = try(each.value.codecommit_description, var.defaults.codecommit_description, null)
  default_branch                        = try(each.value.default_branch, var.defaults.default_branch, null)

  # Codepipelines
  codepipeline_name                     = try(each.value.codepipeline_name, var.defaults.codepipeline_name, null)
  codepipeline_role                     = try(each.value.codepipeline_role, var.defaults.codepipeline_role, null)
  artifact_store                        = try(each.value.artifact_store, var.defaults.artifact_store, {})
  branch_name                           = try(each.value.branch_name, var.defaults.branch_name, null)
  artifact_format                       = try(each.value.artifact_format, var.defaults.artifact_format, null)
  additional_stages                     = try(each.value.additional_stages, var.defaults.additional_stages, [])

  tags                                  = try(each.value.tags, var.defaults.tags, {})
}


module "code_build" {
  source                                = "./modules/code_build"
  for_each                              = nonsensitive(var.code_builds)

  create                                = try(each.value.create, var.defaults.create, true)
  codebuild_name                        = try(each.value.codebuild_name, var.defaults.codebuild_name, null)
  codebuild_description                 = try(each.value.codebuild_description, var.defaults.codebuild_description, null)
  concurrent_build_limit                = try(each.value.concurrent_build_limit, var.defaults.concurrent_build_limit, 1)
  codebuild_role                        = try(each.value.codebuild_role, var.defaults.codebuild_role, null)
  badge_enabled                         = try(each.value.badge_enabled, var.defaults.badge_enabled, false)
  build_timeout                         = try(each.value.build_timeout, var.defaults.build_timeout, 60)
  queued_timeout                        = try(each.value.queued_timeout, var.defaults.queued_timeout, 120)
  source_version                        = try(each.value.source_version, var.defaults.source_version, null)
  encryption_key                        = try(each.value.encryption_key, var.defaults.encryption_key, null)

  artifact_type                         = try(each.value.artifact_type, var.defaults.artifact_type, "CODEPIPELINE")
  artifact_location                     = try(each.value.artifact_location, var.defaults.artifact_location, null)
  secondary_artifact_location           = try(each.value.secondary_artifact_location, var.defaults.secondary_artifact_location, null)
  secondary_artifact_identifier         = try(each.value.secondary_artifact_identifier, var.defaults.secondary_artifact_identifier, null)
  secondary_artifact_encryption_enabled = try(each.value.secondary_artifact_encryption_enabled, var.defaults.secondary_artifact_encryption_enabled, false)
  cache_type                            = try(each.value.cache_type, var.defaults.cache_type, "S3")
  s3_cache_bucket_name                  = try(each.value.s3_cache_bucket_name, var.defaults.s3_cache_bucket_name, null)
  build_compute_type                    = try(each.value.build_compute_type, var.defaults.build_compute_type, null)
  build_image                           = try(each.value.build_image, var.defaults.build_image, null)
  build_image_pull_credentials_type     = try(each.value.build_image_pull_credentials_type, var.defaults.build_image_pull_credentials_type, null)
  build_container_type                  = try(each.value.build_container_type, var.defaults.build_container_type, null)
  privileged_mode                       = try(each.value.privileged_mode, var.defaults.privileged_mode, false)
  environment_variables                 = try(each.value.environment_variables, var.defaults.environment_variables, [])
  buildspec                             = try(each.value.buildspec, var.defaults.buildspec, null)
  source_type                           = try(each.value.source_type, var.defaults.source_type, null)
  source_location                       = try(each.value.source_location, var.defaults.source_location, null)
  report_build_status                   = try(each.value.report_build_status, var.defaults.report_build_status, null)
  git_clone_depth                       = try(each.value.git_clone_depth, var.defaults.git_clone_depth, 0)
  fetch_git_submodules                  = try(each.value.fetch_git_submodules, var.defaults.fetch_git_submodules, false)
  secondary_sources                     = try(each.value.secondary_sources, var.defaults.secondary_sources, [])
  vpc_config                            = try(each.value.vpc_config, var.defaults.vpc_config, null)
  logs_config                           = try(each.value.logs_config, var.defaults.logs_config, {})
  file_system_locations                 = try(each.value.file_system_locations, var.defaults.file_system_locations, {})

  tags                                  = try(each.value.tags, var.defaults.tags, {})
}