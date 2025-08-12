resource "databricks_instance_pool" "this" {
  count = var.create ? 1 : 0
  instance_pool_name = var.instance_pool_name
  min_idle_instances = var.min_idle_instances
  max_capacity = var.max_capacity
  idle_instance_autotermination_minutes = var.idle_instance_autotermination_minutes
  node_type_id = var.node_type_id
  custom_tags = var.custom_tags
  enable_elastic_disk = var.enable_elastic_disk
  preloaded_spark_versions = var.preloaded_spark_versions

  dynamic "aws_attributes" {
    for_each = try([var.aws_attributes], [])
    content {
      zone_id = try(aws_attributes.value.zone_id, null)
      spot_bid_price_percent = try(aws_attributes.value.spot_bid_price_percent, null)
      availability = try(aws_attributes.value.availability, null)
    }
  }

  dynamic "disk_spec" {
    for_each = try([var.disk_spec], [])
    content {
      disk_count = try(disk_spec.value.disk_count, null)
      disk_size = try(disk_spec.value.disk_size, null)
      dynamic "disk_type" {
        for_each = try([disk_spec.value.disk_type], [])
        content {
          ebs_volume_type = try(disk_type.value.ebs_volume_type, null)
        }
      }
    }
  }

  dynamic "preloaded_docker_image" {
    for_each = var.preloaded_docker_image == null ? [] : [var.preloaded_docker_image]
    content {
      url = try(preloaded_docker_image.value.url, "")
      dynamic "basic_auth" {
        for_each = try([preloaded_docker_image.value.basic_auth], [])
        content {
          username = try(basic_auth.value.username, null)
          password = try(basic_auth.value.password, null)
        }
      }
    }
  }
}