output "vpc_id" {
  value       = local.vpc_id
  description = "The ID of VPC Network."
}

output "vpc_name" {
  value       = local.vpc_name
  description = "The name of VPC Network."
}

output "vpc_cidr" {
  value       = local.vpc_cidr
  description = "The CIDR of VPC Network."
}
