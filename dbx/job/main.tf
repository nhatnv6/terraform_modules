module "dbx_job" {
  source                     = "./modules"
  for_each                   = nonsensitive(var.items)

  create                     = try(each.value.create, var.defaults.create, true)
  name                       = try(each.value.name, var.defaults.name, null)
  description                = try(each.value.description, var.defaults.description, null)
  job_clusters               = try(each.value.job_clusters, var.defaults.job_clusters, null)
  existing_cluster_id        = try(each.value.existing_cluster_id, var.defaults.job_cluster, null)
  libraries                  = try(each.value.libraries, var.defaults.libraries, null)
  always_running             = try(each.value.always_running, var.defaults.always_running, null)
  control_run_state          = try(each.value.control_run_state, var.defaults.control_run_state, null)
  timeout_seconds            = try(each.value.timeout_seconds, var.defaults.timeout_seconds, null)
  min_retry_interval_millis  = try(each.value.min_retry_interval_millis, var.defaults.min_retry_interval_millis, null)
  max_concurrent_runs        = try(each.value.max_concurrent_runs, var.defaults.max_concurrent_runs, null)

  email_notifications        = try(each.value.email_notifications, var.defaults.email_notifications, null)
  webhook_notifications      = try(each.value.webhook_notifications, var.defaults.webhook_notifications, null)
  notification_settings      = try(each.value.notification_settings, var.defaults.notification_settings, null)
  schedule                   = try(each.value.schedule, var.defaults.schedule, null)
  trigger                    = try(each.value.trigger, var.defaults.trigger, null)
  queue                      = try(each.value.queue, var.defaults.queue, null)
  continuous                 = try(each.value.continuous, var.defaults.continuous, null)
  parameters                 = try(each.value.parameters, var.defaults.parameters, null)
  git_source                 = try(each.value.git_source, var.defaults.git_source, null)
  health                     = try(each.value.health, var.defaults.health, null)
  run_as                     = try(each.value.run_as, var.defaults.run_as, null)

  tasks                      = try(each.value.tasks, var.defaults.tasks, null)

  tags                       = try(each.value.tags, var.defaults.tags, {})

}

module "dbx_job_permission" {
  source                     = "../permission/modules"
  for_each                   = nonsensitive(var.items)

  create                     = true
  job_id                     = module.dbx_job[each.value.name].id
  access_control             = try(each.value.permissions, var.defaults.permissions, null)
}