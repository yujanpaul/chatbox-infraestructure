variable "project" { type = string }

# TODO: aws_ecr_repository with image scanning + lifecycle policy.

output "repository_url" {
  value       = ""
  description = "ECR repository URL (stub)."
}
