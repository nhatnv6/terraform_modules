output "vpce_id" {
  value       = try(aws_vpc_endpoint.this[0].id, "")
}

output "vpce_arn" {
  value       = try(aws_vpc_endpoint.this[0].arn, "")
}

output "vpce_cidr_blocks" {
  value       = try(aws_vpc_endpoint.this[0].cidr_blocks, "")
}
