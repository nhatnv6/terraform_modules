variable "create_connection" {
  type = bool
}

variable "name" {
  type = string
}

variable "type" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "security_group_id_list" {
  type = list(string)
}

variable "subnet_id" {
  type = string
}

variable "properties" {
  type = map(any)
}