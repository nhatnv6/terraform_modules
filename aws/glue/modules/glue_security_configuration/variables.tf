variable "create" {
  type        = bool
  default     = true
}

variable "name" {
  type        = string
  default     = null
}

variable "cloudwatch_encryption_mode" {
  type        = string
  default     = null
}

variable "job_bookmarks_encryption_mode" {
  type        = string
  default     = null
}


variable "kms_key_arn" {
  type        = string
  default     = null
}

variable "s3_encryption_mode" {
  type        = string
  default     = null
}