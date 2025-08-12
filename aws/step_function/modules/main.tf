locals {
  enable_logging = try(var.logging_configuration["level"], "OFF") != "OFF"
}

resource "aws_cloudwatch_log_group" "this" {
  count = var.create_log_group ? 1 : 0
  name = var.cloudwatch_log_group_name
}

resource "aws_sfn_state_machine" "this" {
  count = var.create ? 1 : 0

  name = var.name

  role_arn   = var.role_arn
  definition = var.definition

  dynamic "logging_configuration" {
    for_each = local.enable_logging ? [true] : []

    content {
      log_destination        = var.create_log_group ? "${aws_cloudwatch_log_group.this[0].arn}:*" : lookup(var.logging_configuration, "log_destination", null)
      include_execution_data = lookup(var.logging_configuration, "include_execution_data", null)
      level                  = lookup(var.logging_configuration, "level", null)
    }
  }

  dynamic "tracing_configuration" {
    for_each = var.enable_xray_tracing ? [true] : []
    content {
      enabled = true
    }
  }

  type = upper(var.type)

  timeouts {
    create = lookup(var.sfn_state_machine_timeouts, "create", null)
    delete = lookup(var.sfn_state_machine_timeouts, "delete", null)
    update = lookup(var.sfn_state_machine_timeouts, "update", null)
  }

  tags = var.tags
}