resource "databricks_job" "this" {
  count = var.create ? 1 : 0
  name = var.name
  description = var.description

  dynamic "job_cluster" {
    for_each = var.job_clusters == null ? []: var.job_clusters
    content {
      job_cluster_key = job_cluster.value.job_cluster_key
      dynamic "new_cluster" {
        for_each = try([job_cluster.value.new_cluster], [])
        content {
          spark_version = new_cluster.value.spark_version
          num_workers = try(new_cluster.value.num_workers, null)
          runtime_engine = try(new_cluster.value.runtime_engine, null)
          driver_node_type_id = try(new_cluster.value.driver_node_type_id, null)
          node_type_id = try(new_cluster.value.node_type_id, null)
          instance_pool_id = try(new_cluster.value.instance_pool_id, null)
          driver_instance_pool_id = try(new_cluster.value.driver_instance_pool_id, null)
          policy_id = try(new_cluster.value.policy_id, null)
          apply_policy_default_values = try(new_cluster.value.apply_policy_default_values, null)
          autotermination_minutes = try(new_cluster.value.autotermination_minutes, null)
          enable_elastic_disk = try(new_cluster.value.enable_elastic_disk, null)
          enable_local_disk_encryption = try(new_cluster.value.enable_local_disk_encryption, null)
          data_security_mode = try(new_cluster.value.data_security_mode, null)
          single_user_name = try(new_cluster.value.single_user_name, null)
          idempotency_token = try(new_cluster.value.idempotency_token, null)
          ssh_public_keys = try(new_cluster.value.ssh_public_keys, null)
          spark_env_vars = try(new_cluster.value.spark_env_vars, null)
          custom_tags = try(new_cluster.value.custom_tags, null)
          spark_conf = try(new_cluster.value.spark_conf, null)

          dynamic "autoscale" {
            for_each = try([new_cluster.value.autoscale], [])
            content {
              min_workers = try(autoscale.value.min_workers, null)
              max_workers = try(autoscale.value.max_workers, null)
            }
          }

          dynamic "cluster_log_conf" {
            for_each = try([new_cluster.value.cluster_log_conf], [])
            content {
              dynamic "dbfs" {
                for_each = try([cluster_log_conf.value.dbfs], [])
                content {
                  destination = dbfs.value.destination
                }
              }
              dynamic "s3" {
                for_each = try([cluster_log_conf.value.s3], [])
                content {
                  destination = s3.value.destination
                  region = try(s3.value.region, null)
                  endpoint = try(s3.value.endpoint, null)
                  enable_encryption = try(s3.value.enable_encryption, null)
                  encryption_type = try(s3.value.encryption_type, null)
                  kms_key = try(s3.value.kms_key, null)
                  canned_acl = try(s3.value.canned_acl, null)
                }
              }
            }
          }

          dynamic "init_scripts" {
            for_each = try([new_cluster.value.init_scripts], [])
            content {
              dynamic "workspace" {
                for_each = try(init_scripts.value.workspace, [])
                content {
                  destination = workspace.value
                }
              }
              dynamic "volumes" {
                for_each = try(init_scripts.value.volumes, [])
                content {
                  destination = volumes.value
                }
              }
              dynamic "dbfs" {
                for_each = try(init_scripts.value.dbfs, [])
                content {
                  destination = dbfs.value
                }
              }
              dynamic "s3" {
                for_each = try(init_scripts.value.s3, [])
                content {
                  destination = s3.value
                }
              }
              dynamic "file" {
                for_each = try(init_scripts.value.file, [])
                content {
                  destination = file.value
                }
              }
            }
          }

          dynamic "aws_attributes" {
            for_each = try([new_cluster.value.aws_attributes], [])
            content {
              zone_id = try(aws_attributes.value.zone_id, null)
              availability = try(aws_attributes.value.availability, null)
              first_on_demand = try(aws_attributes.value.first_on_demand, null)
              spot_bid_price_percent = try(aws_attributes.value.spot_bid_price_percent, null)
              instance_profile_arn = try(aws_attributes.value.instance_profile_arn, null)
              ebs_volume_type = try(aws_attributes.value.ebs_volume_type, null)
              ebs_volume_count = try(aws_attributes.value.ebs_volume_count, null)
              ebs_volume_size = try(aws_attributes.value.ebs_volume_size, null)
            }
          }

          dynamic "docker_image" {
            for_each = try([new_cluster.value.docker_image], [])
            content {
              url = docker_image.value.url
              dynamic "basic_auth" {
                for_each = try([docker_image.value.basic_auth], [])
                content {
                  username = basic_auth.value.username
                  password = basic_auth.value.password
                }
              }
            }
          }
        }
      }
    }
  }

  existing_cluster_id = var.existing_cluster_id

  dynamic "library" {
    for_each = try(var.libraries.pypi, [])
    content {
      pypi {
        package = library.value.package
        repo = try(library.value.repo, null)
      }
    }
  }

  dynamic "library" {
    for_each = try(var.libraries.whl, [])
    content {
      whl = library.value
    }
  }

  dynamic "library" {
    for_each = try(var.libraries.jar, [])
    content {
      jar = library.value
    }
  }

  dynamic "library" {
    for_each = try(var.libraries.maven, [])
    content {
      maven {
        coordinates = library.value.coordinates
        repo = try(library.value.repo, null)
        exclusions = try(library.value.exclusions, null)
      }
    }
  }

  always_running = var.always_running
  control_run_state = var.control_run_state
  timeout_seconds = var.timeout_seconds
  min_retry_interval_millis = var.min_retry_interval_millis
  max_concurrent_runs = var.max_concurrent_runs

  dynamic "email_notifications" {
    for_each = var.email_notifications == null ? []: [var.email_notifications]
    content {
      on_start = try(email_notifications.value.on_start, [])
      on_success = try(email_notifications.value.on_success, [])
      on_failure = try(email_notifications.value.on_failure, [])
      on_duration_warning_threshold_exceeded = try(email_notifications.value.on_duration_warning_threshold_exceeded, [])
      no_alert_for_skipped_runs = try(email_notifications.value.no_alert_for_skipped_runs, false)
    }
  }

  dynamic "webhook_notifications" {
    for_each = var.webhook_notifications == null ? []: [var.webhook_notifications]
    content {
      dynamic "on_start" {
        for_each = try([webhook_notifications.value.on_start], [])
        content {
          id = try(on_start.value.id, null)
        }
      }

      dynamic "on_success" {
        for_each = try([webhook_notifications.value.on_success], [])
        content {
          id = try(on_success.value.id, null)
        }
      }

      dynamic "on_failure" {
        for_each = try([webhook_notifications.value.on_failure], [])
        content {
          id = try(on_failure.value.id, null)
        }
      }

      dynamic "on_duration_warning_threshold_exceeded" {
        for_each = try([webhook_notifications.value.on_duration_warning_threshold_exceeded], [])
        content {
          id = try(on_duration_warning_threshold_exceeded.value.id, null)
        }
      }
    }
  }

  dynamic "notification_settings" {
    for_each = var.notification_settings == null ? []: [var.notification_settings]
    content {
      no_alert_for_skipped_runs = try(notification_settings.value.no_alert_for_skipped_runs, null)
      no_alert_for_canceled_runs = try(notification_settings.value.no_alert_for_canceled_runs, null)
    }
  }

  dynamic "schedule" {
    for_each = var.schedule == null ? []: [var.schedule]
    content {
      quartz_cron_expression = schedule.value.quartz_cron_expression
      timezone_id = schedule.value.timezone_id
      pause_status = try(schedule.value.pause_status, null)
    }
  }

  dynamic "trigger" {
    for_each = var.trigger == null ? []: [var.trigger]
    content {
      dynamic "file_arrival" {
        for_each = try(trigger.value.schedule, [trigger.value.schedule], [])
        content {
          url = file_arrival.value.url
          min_time_between_triggers_seconds = try(file_arrival.value.min_time_between_triggers_seconds, null)
          wait_after_last_change_seconds = try(file_arrival.value.wait_after_last_change_seconds, null)
        }
      }
      pause_status = try(trigger.value.pause_status, null)
    }
  }

  dynamic "queue" {
    for_each = var.queue == null ? [] : [var.queue]
    content {
      enabled = queue.value.enabled
    }
  }

  dynamic "continuous" {
    for_each = var.continuous == null ? []: [var.continuous]
    content {
      pause_status = try(continuous.value.pause_status, null)
    }
  }

  dynamic "parameter" {
    for_each = var.parameters == null ? []: var.parameters
    content {
      name = parameter.value.name
      default = parameter.value.default
    }
  }

  dynamic "git_source" {
    for_each = var.git_source == null ? []: [var.git_source]
    content {
      url = git_source.value.url
      provider = try(git_source.value.provider, null)
      branch = try(git_source.value.branch, null)
      tag = try(git_source.value.tag, null)
      commit = try(git_source.value.commit, null)
    }
  }

  dynamic "health" {
    for_each = var.health == null ? []: [var.health]
    content {
      dynamic "rules" {
        for_each = health.value.rules
        content {
          metric = try(rules.value.metric, null)
          op = try(rules.value.op, null)
          value = try(rules.value.value, null)
        }
      }
    }
  }

  dynamic "run_as" {
    for_each = var.run_as == null ? []: [var.run_as]
    content {
      user_name = try(run_as.value.user_name, null)
      service_principal_name = try(run_as.value.service_principal_name, null)
    }
  }

  dynamic "task" {
    for_each = try(var.tasks, [])
    content {
      task_key = task.value.task_key
      job_cluster_key = try(task.value.job_cluster_key, null)
      existing_cluster_id = try(task.value.existing_cluster_id, null)

      dynamic "depends_on" {
        for_each = try(task.value.depends_on, [])
        content {
          task_key = depends_on.value.task_key
          outcome = try(depends_on.value.outcome, null)
        }
      }

      dynamic "library" {
        for_each = try(task.value.libraries.pypi, [])
        content {
          pypi {
            package = library.value.package
            repo = try(library.value.repo, null)
          }
        }
      }

      dynamic "library" {
        for_each = try(task.value.libraries.whl, [])
        content {
          whl = library.value
        }
      }

      dynamic "library" {
        for_each = try(task.value.libraries.jar, [])
        content {
          jar = library.value
        }
      }

      dynamic "library" {
        for_each = try(task.value.libraries.maven, [])
        content {
          maven {
            coordinates = library.value.coordinates
            repo = try(library.value.repo, null)
            exclusions = try(library.value.exclusions, null)
          }
        }
      }

      run_if = try(task.value.run_if, null)
      retry_on_timeout = try(task.value.retry_on_timeout, null)
      max_retries = try(task.value.max_retries, null)
      timeout_seconds = try(task.value.timeout_seconds, null)
      min_retry_interval_millis = try(task.value.min_retry_interval_millis, null)

      dynamic "email_notifications" {
        for_each = try([task.value.email_notifications], [])
        content {
          on_start = try(email_notifications.value.on_start, [])
          on_success = try(email_notifications.value.on_success, [])
          on_failure = try(email_notifications.value.on_failure, [])
          on_duration_warning_threshold_exceeded = try(email_notifications.value.on_duration_warning_threshold_exceeded)
        }
      }

      dynamic "webhook_notifications" {
        for_each = try([task.value.webhook_notifications], [])
        content {
          dynamic "on_start" {
            for_each = try([webhook_notifications.value.on_start], [])
            content {
              id = try(on_start.value.id, null)
            }
          }

          dynamic "on_success" {
            for_each = try([webhook_notifications.value.on_success], [])
            content {
              id = try(on_success.value.id, null)
            }
          }

          dynamic "on_failure" {
            for_each = try([webhook_notifications.value.on_failure], [])
            content {
              id = try(on_failure.value.id, null)
            }
          }

          dynamic "on_duration_warning_threshold_exceeded" {
            for_each = try([webhook_notifications.value.on_duration_warning_threshold_exceeded], [])
            content {
              id = try(on_duration_warning_threshold_exceeded.value.id, null)
            }
          }
        }
      }

      dynamic "notification_settings" {
        for_each = try([task.value.notification_settings], [])
        content {
          no_alert_for_skipped_runs = try(notification_settings.value.no_alert_for_skipped_runs, null)
          no_alert_for_canceled_runs = try(notification_settings.value.no_alert_for_canceled_runs, null)
          alert_on_last_attempt = try(notification_settings.value.alert_on_last_attempt, null)
        }
      }

      dynamic "health" {
        for_each = try([task.value.health], [])
        content {
          dynamic "rules" {
            for_each = health.value.rules
            content {
              metric = try(rules.value.on_failure, null)
              op = try(rules.value.op, null)
              value = try(rules.value.value, null)
            }
          }
        }
      }

      dynamic "spark_jar_task" {
        for_each = try([task.value.spark_jar_task], [])
        content {
          parameters = try(spark_jar_task.value.parameters, null)
          main_class_name = try(spark_jar_task.value.main_class_name, null)
        }
      }

      dynamic "spark_submit_task" {
        for_each = try([task.value.spark_submit_task], [])
        content {
          parameters = try(spark_submit_task.value.parameters, null)
        }
      }

      dynamic "spark_python_task" {
        for_each = try([task.value.spark_python_task], [])
        content {
          python_file = spark_python_task.value.python_file
          source = try(spark_python_task.value.source, null)
          parameters = try(spark_python_task.value.parameters, null)
        }
      }

      dynamic "notebook_task" {
        for_each = try([task.value.notebook_task], [])
        content {
          notebook_path = notebook_task.value.notebook_path
          source = try(notebook_task.value.source, null)
          base_parameters = try(notebook_task.value.base_parameters, null)
        }
      }

      dynamic "pipeline_task" {
        for_each = try([task.value.pipeline_task], [])
        content {
          pipeline_id = pipeline_task.value.pipeline_id
          full_refresh = try(pipeline_task.value.full_refresh, null)
        }
      }

      dynamic "python_wheel_task" {
        for_each = try([task.value.python_wheel_task], [])
        content {
          entry_point = try(python_wheel_task.value.entry_point, null)
          package_name = try(python_wheel_task.value.package_name, null)
          parameters = try(python_wheel_task.value.parameters, null)
          named_parameters = try(python_wheel_task.value.named_parameters, null)
        }
      }

      dynamic "run_job_task" {
        for_each = try([task.value.run_job_task], [])
        content {
          job_id = run_job_task.value.job_id
          job_parameters = try(run_job_task.value.job_parameters, null)
        }
      }

      dynamic "condition_task" {
        for_each = try([task.value.condition_task], [])
        content {
          left = condition_task.value.left
          right = condition_task.value.right
          op = condition_task.value.op
        }
      }

      dynamic "sql_task" {
        for_each = try([task.value.sql_task], [])
        content {
          warehouse_id = sql_task.value.warehouse_id
          parameters = try(sql_task.value.parameters, null)
          dynamic "query" {
            for_each = try([sql_task.value.query], [])
            content {
              query_id = query.value.query_id
            }
          }
          dynamic "dashboard" {
            for_each = try([sql_task.value.dashboard], [])
            content {
              dashboard_id = dashboard.value.dashboard_id
              custom_subject = try(dashboard.value.custom_subject, null)
              pause_subscriptions = try(dashboard.value.pause_subscriptions, null)
              dynamic "subscriptions" {
                for_each = try([dashboard.value.subscriptions], [])
                content {
                  user_name = subscriptions.value.user_name
                  destination_id = subscriptions.value.destination_id
                }
              }
            }
          }
          dynamic "alert" {
            for_each = try([sql_task.value.alert], [])
            content {
              alert_id = alert.value.alert_id
              dynamic "subscriptions" {
                for_each = try([alert.value.subscriptions], [])
                content {
                  user_name = subscriptions.value.user_name
                  destination_id = subscriptions.value.destination_id
                }
              }
              pause_subscriptions = try(alert.value.pause_subscriptions, null)
            }
          }
          dynamic "file" {
            for_each = try([sql_task.value.file], [])
            content {
              path = file.value.path
            }
          }
        }
      }

    }
  }

  tags = var.tags
}