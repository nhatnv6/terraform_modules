resource "azurerm_resource_group" "this" {
  count = var.create_resource_group ? 1 : 0

  name                        = var.name
  location                    = var.location
  managed_by                  = var.managed_by
  tags                        = var.tags

  timeouts {
    create = lookup(var.timeouts, "create", null)
    read = lookup(var.timeouts, "read", null)
    delete = lookup(var.timeouts, "delete", null)
    update = lookup(var.timeouts, "update", null)
  }
}
