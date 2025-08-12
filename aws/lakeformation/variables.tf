variable "defaults" {
  description = "Map of default values which will be used for each item."
  type        = any
  default     = {}
}

variable "resources" {
  type        = any
  default     = {}
}

variable "permissions" {
  type        = any
  default     = {}
}