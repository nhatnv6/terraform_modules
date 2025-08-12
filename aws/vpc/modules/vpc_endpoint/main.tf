resource "aws_vpc_endpoint" "this" {
  count = var.create ? 1 : 0

  vpc_id       = var.vpc_id
  service_name = var.service_name
  vpc_endpoint_type = var.vpc_endpoint_type
  auto_accept = var.auto_accept
  policy = var.policy
  private_dns_enabled = var.private_dns_enabled
  ip_address_type = var.ip_address_type
  subnet_ids = var.subnet_ids
  security_group_ids = var.security_group_ids
  route_table_ids = var.route_table_ids

  dynamic "dns_options" {
    for_each = var.dns_options == null ? [] : [var.dns_options]
    content {
      dns_record_ip_type = dns_options.value.dns_record_ip_type
    }
  }

  tags = var.tags
}