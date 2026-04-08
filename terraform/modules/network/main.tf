variable "project" { type = string }
variable "environment" { type = string }
variable "cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}

# TODO: VPC, public/private subnets across 2 AZs, IGW, NAT, route tables, default SG.

output "vpc_id" {
  value       = ""
  description = "VPC id (stub)."
}

output "public_subnet_ids" {
  value       = []
  description = "Public subnet ids (stub)."
}

output "private_subnet_ids" {
  value       = []
  description = "Private subnet ids (stub)."
}
