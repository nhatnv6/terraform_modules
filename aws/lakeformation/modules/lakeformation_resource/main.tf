resource "aws_lakeformation_resource" "this" {
  count = var.create ? 1 : 0
  arn = var.arn
  role_arn = var.role_arn
}