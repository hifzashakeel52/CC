provider "aws" {
  region = var.aws_region
}

# Main VPC
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(local.common_tags, {
    Name = "${var.env_prefix}-vpc"
  })
}

# Networking Module
module "networking" {
  source = "./modules/networking"

  vpc_id                 = aws_vpc.main.id
  default_route_table_id = aws_vpc.main.default_route_table_id
  subnet_cidr_block      = var.subnet_cidr_block
  availability_zone      = var.availability_zone
  env_prefix             = var.env_prefix
}

# Security Module
module "security" {
  source = "./modules/security"

  vpc_id     = aws_vpc.main.id
  env_prefix = var.env_prefix
  ssh_cidr   = var.ssh_cidr
}

# Nginx Reverse Proxy Server
module "nginx" {
  source = "./modules/webserver"

  env_prefix        = var.env_prefix
  instance_name     = "nginx"
  instance_suffix   = "nginx"
  instance_type     = var.instance_type
  ami_id            = var.ami_id
  availability_zone = var.availability_zone
  subnet_id         = module.networking.subnet_id
  security_group_id = module.security.nginx_sg_id
  public_key        = var.public_key
  script_path       = "scripts/nginx-setup.sh"
  common_tags       = local.common_tags
}

# Three Apache Backend Servers
module "backend_servers" {
  source = "./modules/webserver"

  for_each = {
    for server in var.backend_servers : server.name => server
  }

  env_prefix        = var.env_prefix
  instance_name     = each.value.name
  instance_suffix   = each.value.suffix
  instance_type     = var.instance_type
  ami_id            = var.ami_id
  availability_zone = var.availability_zone
  subnet_id         = module.networking.subnet_id
  security_group_id = module.security.backend_sg_id
  public_key        = var.public_key
  script_path       = each.value.script_path
  common_tags       = local.common_tags
}
