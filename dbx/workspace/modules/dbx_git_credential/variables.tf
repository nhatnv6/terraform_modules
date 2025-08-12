variable "create" {
  type        = bool
  default     = true
}

variable "git_username" {
  type        = string
  default     = null
}

variable "git_provider" {
  type        = string
  default     = null
}

variable "personal_access_token" {
  type        = string
  default     = null
}

variable "force" {
  type        = string
  default     = null
}