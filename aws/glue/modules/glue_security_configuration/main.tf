resource "aws_glue_security_configuration" "this" {
  count = var.create ? 1 : 0
  name = try(var.name, null)

  encryption_configuration {
    cloudwatch_encryption {
      cloudwatch_encryption_mode = try(var.cloudwatch_encryption_mode, null)
    }

    job_bookmarks_encryption {
      job_bookmarks_encryption_mode = try(var.job_bookmarks_encryption_mode, null)
    }

    s3_encryption {
      kms_key_arn        = try(var.kms_key_arn, null)
      s3_encryption_mode = try(var.s3_encryption_mode, null)
    }
  }
}