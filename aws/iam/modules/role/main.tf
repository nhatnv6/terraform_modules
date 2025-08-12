resource "aws_iam_role" "this" {
  count = var.create_role ? 1 : 0

  name                 = var.role_name
  path                 = var.role_path
  max_session_duration = var.max_session_duration
  description          = var.role_description

  permissions_boundary  = var.role_permissions_boundary_arn

  assume_role_policy = var.assume_role_policy

  managed_policy_arns = concat([aws_iam_policy.this[0].arn], var.custom_policy_arns)

  force_detach_policies = var.force_detach_policies

  tags = var.tags
}

resource "aws_iam_policy" "this" {
  count = var.create_policy ? 1 : 0

  name        = var.policy_name
  path        = var.policy_path
  description = var.policy_description

  policy = var.policy

  tags = var.tags
}

resource "aws_iam_instance_profile" "this" {
  count = var.create_instance_profile ? 1 : 0
  name = var.instance_profile_name
  role = aws_iam_role.this[0].name
  tags = var.tags
}