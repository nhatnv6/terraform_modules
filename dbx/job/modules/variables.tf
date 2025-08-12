variable "create" {
  type        = bool
  default     = true
}

variable "name" {
  type        = string
  default     = null
}

variable "description" {
  type        = string
  default     = null
}

variable "job_clusters" {
  type        = any
  default     = null
}

variable "existing_cluster_id" {
  type        = string
  default     = null
}

variable "always_running" {
  type        = bool
  default     = null
}

variable "control_run_state" {
  type        = bool
  default     = null
}

variable "libraries" {
  type        = any
  default     = null
}

variable "timeout_seconds" {
  type        = number
  default     = null
}

variable "min_retry_interval_millis" {
  type        = number
  default     = null
}

variable "max_concurrent_runs" {
  type        = number
  default     = null
}

variable "email_notifications" {
  type        = any
  default     = null
}

variable "webhook_notifications" {
  type        = any
  default     = null
}

variable "notification_settings" {
  type        = map(any)
  default     = null
}

variable "schedule" {
  type        = map(any)
  default     = null
}

variable "trigger" {
  type        = map(any)
  default     = null
}

variable "queue" {
  type        = map(any)
  default     = null
}

variable "continuous" {
  type        = map(any)
  default     = null
}

variable "parameters" {
  type        = any
  default     = null
}

variable "git_source" {
  type        = map(any)
  default     = null
}

variable "health" {
  type        = map(any)
  default     = null
}

variable "run_as" {
  type        = map(any)
  default     = null
}

variable "tasks" {
  type        = any
  default     = null
}

variable "tags" {
  type        = map(string)
  default     = {}
}