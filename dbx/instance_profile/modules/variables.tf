variable "create" {
  type        = bool
  default     = true
}

variable "instance_profile_arn" {
  type        = string
  default     = null
}

variable "iam_role_arn" {
  type        = string
  default     = null
}

variable "is_meta_instance_profile" {
  type        = bool
  default     = null
}

variable "skip_validation" {
  type        = bool
  default     = null
}
