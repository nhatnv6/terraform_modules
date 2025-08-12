data "aws_vpc" "selected" {
  count = length(var.vpc_config) > 0 ? 1 : 0
  filter {
    name = try(var.vpc_config.vpc_filter_key, null)
    values = try(var.vpc_config.vpc_filter_value, null)
  }
}

data "aws_subnets" "selected" {
  count = length(var.vpc_config) > 0 ? 1 : 0
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.selected[0].id]
  }

  filter {
    name   = try(var.vpc_config.subnets_filter_key, null)
    values = try(var.vpc_config.subnets_filter_value, null)
  }
}

data "aws_security_groups" "selected" {
  count = length(var.vpc_config) > 0 ? 1 : 0
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.selected[0].id]
  }

  filter {
    name = try(var.vpc_config.sg_filter_key, null)
    values = try(var.vpc_config.sg_filter_value, null)
  }
}