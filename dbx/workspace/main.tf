module "dbx_repo" {
  source                     = "./modules/dbx_repo"
  for_each                   = var.repos

  create                     = try(each.value.create, var.defaults.create, true)
  url                        = try(each.value.url, var.defaults.url, null)
  git_provider               = try(each.value.git_provider, var.defaults.git_provider, null)
  path                       = try(each.value.path, var.defaults.path, null)
  branch                     = try(each.value.branch, var.defaults.branch, null)
  tag                        = try(each.value.tag, var.defaults.tag, null)
  sparse_checkout            = try(each.value.sparse_checkout, var.defaults.sparse_checkout, null)
}

module "dbx_git_credential" {
  source                     = "./modules/dbx_git_credential"
  for_each                   = var.git_credentials

  create                     = try(each.value.create, var.defaults.create, true)
  git_username               = try(each.value.git_username, var.defaults.git_username, null)
  personal_access_token      = try(each.value.personal_access_token, var.defaults.personal_access_token, null)
  git_provider               = try(each.value.git_provider, var.defaults.git_provider, null)
  force                      = try(each.value.force, var.defaults.force, null)
}

module "dbx_directory" {
  source                     = "./modules/dbx_directory"
  for_each                   = var.directories

  create                     = try(each.value.create, var.defaults.create, true)
  path                       = try(each.value.path, var.defaults.path, null)
  delete_recursive           = try(each.value.delete_recursive, var.defaults.delete_recursive, null)
}

module "dbx_workspace_file" {
  source                     = "./modules/dbx_file"
  for_each                   = var.files

  create                     = try(each.value.create, var.defaults.create, true)
  path                       = try(each.value.path, var.defaults.path, null)
  file_source                = try(each.value.source, var.defaults.source, null)
  content_base64             = try(each.value.content_base64, var.defaults.content_base64, null)
}

module "dbx_folder_permission" {
  source                     = "../permission/modules"
  for_each                   = var.directories

  create                     = true
  directory_path             = module.dbx_directory[each.value.name].path
  access_control             = try(each.value.permissions, var.defaults.permissions, null)
}