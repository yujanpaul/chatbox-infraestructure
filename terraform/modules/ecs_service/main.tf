variable "project" { type = string }
variable "environment" { type = string }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "image_uri" { type = string }
variable "container_port" {
  type    = number
  default = 8000
}

# TODO: ECS cluster, task definition, service, ALB + target group, IAM roles, CloudWatch log group.

output "service_name" {
  value       = ""
  description = "ECS service name (stub)."
}
