variable "create" {
  description = "Controls whether resources should be created"
  type        = bool
  default     = true
}

variable "arn" {
  type        = string
  default     = null
}

variable "role_arn" {
  type        = string
  default     = null
}