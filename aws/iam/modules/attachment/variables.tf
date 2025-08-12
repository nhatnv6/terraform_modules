variable "create_policy" {
  description = "Whether to create the IAM policy"
  type        = bool
  default     = true
}

variable "policy_name" {
  description = "The name of the policy"
  type        = string
  default     = ""
}

variable "policy_path" {
  description = "The path of the policy in IAM"
  type        = string
  default     = "/"
}

variable "policy_description" {
  description = "The description of the policy"
  type        = string
  default     = "IAM Policy"
}

variable "policy" {
  description = "The path of the policy in IAM (tpl file)"
  type        = string
  default     = ""
}

variable "tags" {
  description = "A map of tags to add to IAM role resources"
  type        = map(string)
  default     = {}
}

variable "create_policy_attachment" {
  type        = bool
  default     = true
}

variable "policy_attachment_name" {
  type        = string
  default     = null
}

variable "attached_role_names" {
  type        = list(string)
  default     = []
}

variable "attached_user_names" {
  type        = list(string)
  default     = []
}

variable "attached_group_names" {
  type        = list(string)
  default     = []
}
