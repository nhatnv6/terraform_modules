variable "create" {
  type        = bool
  default     = true
}

variable "instance_pool_name" {
  type        = string
  default     = null
}

variable "min_idle_instances" {
  type        = number
  default     = null
}

variable "max_capacity" {
  type        = number
  default     = null
}

variable "idle_instance_autotermination_minutes" {
  type        = number
  default     = null
}

variable "node_type_id" {
  type        = string
  default     = null
}

variable "custom_tags" {
  type        = map(any)
  default     = null
}

variable "aws_attributes" {
  type        = any
  default     = null
}

variable "enable_elastic_disk" {
  type        = bool
  default     = null
}

variable "preloaded_spark_versions" {
  type        = list(any)
  default     = null
}

variable "disk_spec" {
  type        = any
  default     = null
}

variable "preloaded_docker_image" {
  type        = any
  default     = null
}