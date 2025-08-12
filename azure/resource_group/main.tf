module "resource_group" {
  source                             = "./modules"
  for_each                           = var.items

  create_resource_group              = try(each.value.create_resource_group, var.defaults.create_resource_group, true)
  name                               = try(each.value.name, var.defaults.name, null)
  location                           = try(each.value.location, var.defaults.location, null)
  managed_by                         = try(each.value.managed_by, var.defaults.managed_by, null)

  tags                               = try(each.value.tags, var.defaults.tags, {})
  timeouts = try(each.value.timeouts, var.defaults.timeouts, {
    create = "10m"
    read   = "10m"
    update = "60m"
    delete = "10m"
  })
}
