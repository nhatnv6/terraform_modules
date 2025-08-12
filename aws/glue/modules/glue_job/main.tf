resource "aws_glue_job" "this" {
  count = var.create_job ? 1 : 0

  name                   = var.name
  role_arn               = var.role_arn
  security_configuration = var.security_configuration_name
  glue_version = var.glue_version

  number_of_workers      = var.number_of_workers
  worker_type            = var.worker_type

  max_capacity = var.max_capacity
  execution_class = var.execution_class

  execution_property {
    max_concurrent_runs = var.max_concurrent_runs
  }

  command {
    name            = var.job_command_name
    script_location = var.script_location
    python_version  = var.python_version
  }

  connections = [for conn_name in var.connections_ref_name: conn_name]
  default_arguments = var.default_arguments

  tags = var.tags
}