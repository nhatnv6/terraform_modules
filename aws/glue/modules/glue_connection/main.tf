resource "aws_glue_connection" "this" {
  count = var.create_connection ? 1 : 0
  name            = var.name
  connection_type = var.type

  physical_connection_requirements {
    availability_zone      = var.availability_zone
    security_group_id_list = var.security_group_id_list
    subnet_id              = var.subnet_id
  }

  connection_properties = var.properties
}