terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}

# module "network" {
#   source      = "../../modules/network"
#   project     = var.project
#   environment = var.environment
# }

# module "ecr" {
#   source  = "../../modules/ecr"
#   project = var.project
# }

# module "ecs_service" {
#   source         = "../../modules/ecs_service"
#   project        = var.project
#   environment    = var.environment
#   vpc_id         = module.network.vpc_id
#   subnet_ids     = module.network.private_subnet_ids
#   image_uri      = "${module.ecr.repository_url}:latest"
# }
