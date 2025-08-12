variable "create" {
  type        = bool
  default     = true
}

variable "crawler_name" {
  type        = string
  description = "Glue crawler name. If not provided, the name will be generated from the context."
  default     = null
}

variable "crawler_description" {
  type        = string
  description = "Glue crawler description."
  default     = null
}

variable "database_name" {
  type        = string
  description = "Glue catalog database."
}

variable "role" {
  type        = string
  description = "The IAM role friendly name (including path without leading slash), or ARN of an IAM role, used by the crawler to access other resources."
}

variable "schedule" {
  type        = string
  description = "A cron expression for the schedule."
  default     = null
}

variable "classifiers" {
  type        = list(string)
  description = "List of custom classifiers. By default, all AWS classifiers are included in a crawl, but these custom classifiers always override the default classifiers for a given classification."
  default     = null
}

variable "configuration" {
  type        = string
  description = "JSON string of configuration information."
  default     = null
}

variable "jdbc_target" {
  # Using `type = list(any)` since some of the the fields are optional and we don't want to force the caller to specify all of them and set to `null` those not used
  type        = list(map(any))
  description = "List of nested JBDC target arguments."
  default     = null
}

variable "dynamodb_target" {
  # Using `type = list(any)` since some of the the fields are optional and we don't want to force the caller to specify all of them and set to `null` those not used
  type        = list(map(any))
  description = "List of nested DynamoDB target arguments."
  default     = null
}

variable "s3_target" {
  # Using `type = list(any)` since some of the the fields are optional and we don't want to force the caller to specify all of them and set to `null` those not used
  type        = list(map(any))
  description = "List of nested Amazon S3 target arguments."
  default     = null
}

variable "mongodb_target" {
  # Using `type = list(any)` since some of the the fields are optional and we don't want to force the caller to specify all of them and set to `null` those not used
  type        = list(map(any))
  description = "List of nested MongoDB target arguments."
  default     = null
}

variable "catalog_target" {
  type = list(map(any))
  description = "List of nested Glue catalog target arguments."
  default     = null
}

variable "delta_target" {
  type = list(map(any))
  description = "List of nested Delta target arguments."
  default     = null
}

variable "table_prefix" {
  type        = string
  description = "The table prefix used for catalog tables that are created."
  default     = null
}

variable "security_configuration" {
  type        = string
  description = "The name of Security Configuration to be used by the crawler."
  default     = null
}

variable "schema_change_policy" {
  # Using `type = map(string)` since some of the the fields are optional and we don't want to force the caller to specify all of them and set to `null` those not used
  type        = map(string)
  description = "Policy for the crawler's update and deletion behavior."
  default     = null
}

variable "lineage_configuration" {
  type = map(any)
  description = "Specifies data lineage configuration settings for the crawler."
  default     = null
}

variable "recrawl_policy" {
  type = map(any)
  description = "A policy that specifies whether to crawl the entire dataset again, or to crawl only folders that were added since the last crawler run."
  default     = null
}

variable "tags" {
  type = map(string)
}