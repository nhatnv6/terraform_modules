variable "create" {
  type        = bool
  default     = true
}

variable "name" {
  type        = string
  default     = null
}

variable "catalog_id" {
  type        = string
  default     = null
}

variable "description" {
  type        = string
  default = null
}

variable "location_uri" {
  type        = string
  default = null
}

variable "parameters" {
  type        = map(string)
  default     = null
}

variable "tags" {
  type = map(string)
}