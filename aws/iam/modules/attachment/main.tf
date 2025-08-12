resource "aws_iam_policy" "this" {
  count = var.create_policy ? 1 : 0

  name        = var.policy_name
  path        = var.policy_path
  description = var.policy_description

  policy = var.policy

  tags = var.tags
}

resource "aws_iam_policy_attachment" "this" {
  count      = var.create_policy_attachment ? 1 : 0
  name       = var.policy_attachment_name
  roles      = var.attached_role_names
  users      = var.attached_user_names
  groups      = var.attached_group_names
  policy_arn = aws_iam_policy.this[0].arn
}