variable "create_secret" {
  type = bool
}

variable "name" {
  type = string
}

variable "name_prefix" {
  type = string
}

variable "description" {
  type = string
}

variable "policy" {
  type = string
}

variable "recovery_window_in_days" {
  type = number
}

variable "force_overwrite_replica_secret" {
  type = bool
}

variable "kms_key_arn" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "replica" {
  type = map(object({
    region = string
    kms_key_arn = string
  }))
}

variable "secret_string" {
  type = string
}

variable "secret_binary" {
  type = string
}

variable "rotation_lambda_arn" {
  type = string
}

variable "automatically_after_days" {
  type = number
}