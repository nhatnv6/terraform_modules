variable "defaults" {
  description = "Map of default values which will be used for each item."
  type        = any
  default     = {}
}

variable "glues" {
  description = "A name can be reused across resources in this module."
  type        = map(object({
    create_job = bool
    name = string
    role_arn = string
    security_configuration_name = string
    glue_version = string
    number_of_workers = number
    worker_type = string
    max_capacity = number
    execution_class = string
    max_concurrent_runs = number
    job_command_name = string
    script_location = string
    python_version = string
    connections_ref_name = list(string)
    default_arguments = map(string)
    tags = map(string)
  }))
}

variable "connections" {
  type = map(object({
    create_connection = bool,
    name = string
    type = string
    availability_zone = string
    security_group_id_list = list(string)
    subnet_id = string
    properties = map(any)
  }))
}

variable "crawlers" {
  type = map(any)
}

variable "security_configurations" {
  type = map(any)
}

variable "catalog_databases" {
  type = map(any)
}