locals {
  common_tags = {
    Environment = var.env_prefix
    ManagedBy   = "Terraform"
    Project     = "Cloud Computing Assignment 02"
  }

  resource_name_prefix = var.env_prefix
}
