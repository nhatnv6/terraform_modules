resource "aws_secretsmanager_secret" "this" {
  count = var.create_secret ? 1 : 0
  name = var.name
  name_prefix = var.name_prefix
  description = var.description
  policy = var.policy
  recovery_window_in_days = var.recovery_window_in_days
  force_overwrite_replica_secret = var.force_overwrite_replica_secret
  kms_key_id = var.kms_key_arn
  tags = var.tags

  dynamic "replica" {
    for_each = var.replica
    content {
      region = replica.value.region
      kms_key_id = replica.value.kms_key_arn
    }
  }
}

resource "aws_secretsmanager_secret_version" "this" {
  count = var.create_secret ? 1 : 0
  secret_id = aws_secretsmanager_secret.this[0].id
  secret_string = var.secret_string
  secret_binary = var.secret_binary
  lifecycle {
    ignore_changes = [
      secret_string,
      secret_binary,
      secret_id,
    ]
  }
}

resource "aws_secretsmanager_secret_rotation" "this" {
  count = var.create_secret && var.rotation_lambda_arn != null ? 1 : 0
  secret_id = aws_secretsmanager_secret.this[0].id
  rotation_lambda_arn = var.rotation_lambda_arn

  rotation_rules {
    automatically_after_days = var.automatically_after_days
  }

  lifecycle {
    ignore_changes = [
      secret_id,
    ]
  }
}
