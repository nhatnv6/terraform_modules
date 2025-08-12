module "vpc_endpoint" {
  source              = "./modules/vpc_endpoint"
  for_each            = var.items

  create              = try(each.value.create, var.defaults.create, true)
  vpc_id              = try(each.value.vpc_id, var.defaults.vpc_id, null)
  service_name        = try(each.value.service_name, var.defaults.service_name, null)
  vpc_endpoint_type   = try(each.value.vpc_endpoint_type, var.defaults.vpc_endpoint_type, null)
  auto_accept         = try(each.value.auto_accept, var.defaults.auto_accept, null)
  policy              = try(each.value.policy, var.defaults.policy, null)
  private_dns_enabled = try(each.value.private_dns_enabled, var.defaults.private_dns_enabled, false)
  ip_address_type     = try(each.value.ip_address_type, var.defaults.ip_address_type, null)
  subnet_ids          = try(each.value.subnet_ids, var.defaults.subnet_ids, [])
  security_group_ids  = try(each.value.security_group_ids, var.defaults.security_group_ids, [])
  route_table_ids     = try(each.value.route_table_ids, var.defaults.route_table_ids, [])
  dns_options         = try(each.value.dns_options, var.defaults.dns_options, null)
  tags                = try(each.value.tags, var.defaults.tags, {})
}