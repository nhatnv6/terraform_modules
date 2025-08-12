variable "create" {
  type        = bool
  default     = true
}

variable "url" {
  type        = string
  default     = null
}

variable "path" {
  type        = string
  default     = null
}

variable "git_provider" {
  type        = string
  default     = null
}

variable "branch" {
  type        = string
  default     = null
}

variable "tag" {
  type        = string
  default     = null
}

variable "sparse_checkout" {
  type        = any
  default     = null
}