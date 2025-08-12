variable "create" {
  type        = bool
  default     = true
}

variable "spark_version" {
  type        = string
  default     = null
}

variable "cluster_name" {
  type        = string
  default     = null
}

variable "num_workers" {
  type        = number
  default     = null
}

variable "runtime_engine" {
  type        = string
  default     = null
}

variable "driver_node_type_id" {
  type        = string
  default     = null
}

variable "node_type_id" {
  type        = string
  default     = null
}

variable "instance_pool_id" {
  type        = string
  default     = null
}

variable "driver_instance_pool_id" {
  type        = string
  default     = null
}

variable "policy_id" {
  type        = string
  default     = null
}

variable "apply_policy_default_values" {
  type        = bool
  default     = null
}

variable "autotermination_minutes" {
  type        = number
  default     = null
}

variable "enable_elastic_disk" {
  type        = bool
  default     = null
}

variable "enable_local_disk_encryption" {
  type        = bool
  default     = null
}

variable "data_security_mode" {
  type        = string
  default     = null
}

variable "single_user_name" {
  type        = string
  default     = null
}

variable "idempotency_token" {
  type        = string
  default     = null
}

variable "ssh_public_keys" {
  type        = list(string)
  default     = null
}

variable "spark_env_vars" {
  type        = any
  default     = null
}


variable "custom_tags" {
  type        = any
  default     = null
}

variable "spark_conf" {
  type        = any
  default     = null
}

variable "autoscale" {
  type        = any
  default     = null
}

variable "cluster_log_conf" {
  type        = any
  default     = null
}

variable "init_scripts" {
  type        = any
  default     = null
}

variable "aws_attributes" {
  type        = any
  default     = null
}

variable "docker_image" {
  type        = any
  default     = null
}

variable "library" {
  type        = any
  default     = null
}