variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
}

variable "availability_zone" {
  description = "AWS availability zone"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr_block))
    error_message = "The VPC CIDR block must be a valid IPv4 CIDR."
  }
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.subnet_cidr_block))
    error_message = "The subnet CIDR block must be a valid IPv4 CIDR."
  }
}

variable "env_prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "public_key" {
  description = "Path to the SSH public key"
  type        = string
}

variable "backend_servers" {
  description = "List of backend web servers"

  type = list(object({
    name        = string
    suffix      = string
    script_path = string
  }))
}
variable "ssh_cidr" {
  description = "Public IP address allowed to access SSH"
  type        = string

  validation {
    condition     = can(cidrhost(var.ssh_cidr, 0))
    error_message = "ssh_cidr must be a valid CIDR block."
  }
}
