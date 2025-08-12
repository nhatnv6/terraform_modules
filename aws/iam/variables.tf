variable "defaults" {
  description = "Map of default values which will be used for each item."
  type        = any
  default     = {}
}

variable "roles" {
  description = "A name can be reused across resources in this module."
  type        = map(any)
}

variable "attachments" {
  description = "A name can be reused across resources in this module."
  type        = map(any)
}