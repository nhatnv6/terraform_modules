variable "create" {
  type        = bool
  default     = true
}

variable "cluster_id" {
  type        = string
  default     = null
}

variable "cluster_policy_id" {
  type        = string
  default     = null
}

variable "instance_pool_id" {
  type        = string
  default     = null
}

variable "job_id" {
  type        = string
  default     = null
}

variable "pipeline_id" {
  type        = string
  default     = null
}

variable "notebook_id" {
  type        = string
  default     = null
}

variable "notebook_path" {
  type        = string
  default     = null
}

variable "directory_id" {
  type        = string
  default     = null
}

variable "directory_path" {
  type        = string
  default     = null
}

variable "repo_id" {
  type        = string
  default     = null
}

variable "repo_path" {
  type        = string
  default     = null
}

variable "experiment_id" {
  type        = string
  default     = null
}

variable "registered_model_id" {
  type        = string
  default     = null
}

variable "serving_endpoint_id" {
  type        = string
  default     = null
}

variable "authorization" {
  type        = string
  default     = null
}

variable "sql_endpoint_id" {
  type        = string
  default     = null
}

variable "sql_dashboard_id" {
  type        = string
  default     = null
}

variable "sql_query_id" {
  type        = string
  default     = null
}

variable "sql_alert_id" {
  type        = string
  default     = null
}

variable "access_control" {
  type        = any
  default     = null
}