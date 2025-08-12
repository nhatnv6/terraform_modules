variable "create_job" {
  type        = bool
}

variable "name" {
  type        = string
}

variable "role_arn" {
  type        = string
}

variable "security_configuration_name" {
  type = string
}

variable "glue_version" {
  type        = string
}

variable "number_of_workers" {
  type = number
}

variable "worker_type" {
  type = string
}

variable "max_concurrent_runs" {
  type        = number
}


variable "job_command_name" {
  type = string
}

variable "script_location" {
  type = string
}

variable "python_version" {
  type = string
}

variable "connections_ref_name" {
  type = list(string)
}

variable "default_arguments" {
  type = map(string)
}

variable "execution_class" {
  type = string
}

variable "max_capacity" {
  type = number
}

variable "tags" {
  type = map(string)
}