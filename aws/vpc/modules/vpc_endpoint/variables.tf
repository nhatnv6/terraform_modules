variable "create" {
  type = bool
  default = true
}

variable "service_name" {
  type = string
  default = null
}

variable "vpc_id" {
  type = string
  default = null
}

variable "vpc_endpoint_type" {
  type = string
  default = null
}

variable "auto_accept" {
  type = bool
  default = null
}

variable "policy" {
  type = string
  default = null
}

variable "private_dns_enabled" {
  type = bool
  default = false
}

variable "ip_address_type" {
  type = string
  default = null
}

variable "subnet_ids" {
  type = list(string)
  default = []
}

variable "security_group_ids" {
  type = list(string)
  default = []
}

variable "route_table_ids" {
  type = list(string)
  default = []
}

variable "dns_options" {
  type = map(object({
    dns_record_ip_type = string
    private_dns_only_for_inbound_resolver_endpoint = bool
  }))
  default = null
}

variable "tags" {
  type = map(string)
  default = {}
}