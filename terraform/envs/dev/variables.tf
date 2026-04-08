variable "aws_region" {
  type        = string
  description = "AWS region to deploy into."
  default     = "us-east-1"
}

variable "project" {
  type        = string
  description = "Project name, used as a tag and resource prefix."
  default     = "chatbot"
}

variable "environment" {
  type        = string
  description = "Environment name."
  default     = "dev"
}
