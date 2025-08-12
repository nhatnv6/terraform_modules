variable "create" {
  type        = bool
  default     = true
}

variable "codecommit_description" {
  type        = string
  default     = null
}

variable "default_branch" {
  type        = string
  default     = null
}

variable "codecommit_repo_name" {
  type        = string
  default     = null
}

variable "codebuild_name" {
  type        = string
  default     = null
}

variable "codebuild_description" {
  type        = string
  default     = null
}

variable "codebuild_role" {
  type        = string
  default     = null
}

variable "codepipeline_name" {
  type        = string
  default     = null
}

variable "codepipeline_role" {
  type        = string
  default     = null
}

variable "artifact_store" {
  type        = map(string)
  default     = {}
}

variable "branch_name" {
  type        = string
  default     = null
}

variable "artifact_format" {
  type        = string
  default     = null
}

variable "additional_stages" {
  type        = any
  default     = []
}

variable "tags" {
  type        = map(string)
  default     = {}
}