resource "databricks_cluster" "this" {
  count = var.create ? 1 : 0
  spark_version = var.spark_version
  cluster_name = var.cluster_name
  num_workers = var.num_workers
  runtime_engine = var.runtime_engine
  driver_node_type_id = var.driver_node_type_id
  node_type_id = var.node_type_id
  instance_pool_id = var.instance_pool_id
  driver_instance_pool_id = var.driver_instance_pool_id
  policy_id = var.policy_id
  apply_policy_default_values = var.apply_policy_default_values
  autotermination_minutes = var.autotermination_minutes
  enable_elastic_disk = var.enable_elastic_disk
  enable_local_disk_encryption = var.enable_local_disk_encryption
  data_security_mode = var.data_security_mode
  single_user_name = var.single_user_name
  idempotency_token = var.idempotency_token
  ssh_public_keys = var.ssh_public_keys
  spark_env_vars = var.spark_env_vars
  custom_tags = var.custom_tags
  spark_conf = var.spark_conf

  dynamic "autoscale" {
    for_each = try([var.autoscale], [])
    content {
      min_workers = try(autoscale.value.min_workers, null)
      max_workers = try(autoscale.value.max_workers, null)
    }
  }

  dynamic "cluster_log_conf" {
    for_each = var.cluster_log_conf == null ? []: [var.cluster_log_conf]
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
    for_each = var.init_scripts == null ? []: [var.init_scripts]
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
    for_each = var.aws_attributes == null ? []: [var.aws_attributes]
    content {
      zone_id = aws_attributes.value.zone_id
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
    for_each = var.docker_image == null ? [] : [var.docker_image]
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

  dynamic "library" {
    for_each = try(var.library.pypis, [])
    content {
      pypi {
        package = library.value
      }
    }
  }

  dynamic "library" {
    for_each = try(var.library.whls, [])
    content {
      whl = library.value
    }
  }

  dynamic "library" {
    for_each = try(var.library.jars, [])
    content {
      jar = library.value
    }
  }

  dynamic "library" {
    for_each = try(var.library.mavens, [])
    content {
      maven {
        coordinates = library.value.coordinates
        exclusions = try(library.value.exclusions, null)
      }
    }
  }
}