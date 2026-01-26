variable "aws_region" {
  description = "AWS region for resource deployment"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name used as prefix for resource naming"
  type        = string
  default     = "poc-roles"
}

module "infrastructure" {
  source       = "../../infrastructure"
  project_name = var.project_name
}

output "bucket_name" {
  value = module.infrastructure.bucket_name
}
