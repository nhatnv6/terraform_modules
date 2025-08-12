variable "create" {
  description = "Controls whether resources should be created"
  type        = bool
  default     = true
}

variable "principal" {
  type        = string
  default     = null
}

variable "permissions" {
  type        = list(string)
  default     = []
}

variable "catalog_resource" {
  type        = any
  default     = null
}

variable "data_location" {
  type        = any
  default     = null
}

variable "database" {
  type = any
  default = null
}

variable "lf_tag" {
  type = any
  default = null
}

variable "lf_tag_policy" {
  type = any
  default = null
}

variable "table" {
  type = any
  default = null
}

variable "table_with_columns" {
  type = any
  default = null
}
