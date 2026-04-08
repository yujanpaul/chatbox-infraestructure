variable "project" { type = string }
variable "environment" { type = string }

# TODO: aws_opensearch_domain sized for vector search; access policy; security config.
# Production replacement for local Chroma vector store.

output "endpoint" {
  value       = ""
  description = "OpenSearch endpoint (stub)."
}
