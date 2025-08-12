variable "create_resource_group" {
  type        = bool
  default     = true
}

variable "name" {
  type        = string
  default     = null
}

variable "location" {
  type        = string
  default     = null
}

variable "managed_by" {
  type        = string
  default     = null
}

variable "tags" {
  description = "A map of tags to add to all resources"
  type        = map(string)
  default     = {}
}

variable "timeouts" {
  description = "Updated Terraform resource management timeouts"
  type        = map(string)
  default = {
    create = "10m"
    read   = "10m"
    update = "60m"
    delete = "10m"
  }
}
