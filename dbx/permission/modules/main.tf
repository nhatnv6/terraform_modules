resource "databricks_permissions" "this" {
  count = var.create ? 1 : 0
  cluster_id = var.cluster_id
  cluster_policy_id = var.cluster_policy_id
  instance_pool_id = var.instance_pool_id
  job_id = var.job_id
  pipeline_id = var.pipeline_id
  notebook_id = var.notebook_id
  notebook_path = var.notebook_path
  directory_id = var.directory_id
  directory_path = var.directory_path
  repo_id = var.repo_id
  repo_path = var.repo_path
  experiment_id = var.experiment_id
  registered_model_id = var.registered_model_id
  serving_endpoint_id = var.serving_endpoint_id
  authorization = var.authorization
  sql_endpoint_id = var.sql_endpoint_id
  sql_dashboard_id = var.sql_dashboard_id
  sql_query_id = var.sql_query_id
  sql_alert_id = var.sql_alert_id

  dynamic "access_control" {
    for_each = var.access_control == null ? []: var.access_control
    content {
      permission_level = access_control.value.level
      group_name = try(access_control.value.group_name, null)
      user_name = try(access_control.value.user_name, null)
      service_principal_name = try(access_control.value.service_principal_name, null)
    }
  }
}