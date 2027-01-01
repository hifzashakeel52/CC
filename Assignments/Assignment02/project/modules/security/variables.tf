variable "vpc_id" {
  description = "ID of the VPC for security groups"
  type        = string
}

variable "env_prefix" {
  description = "Environment prefix for resource naming"
  type        = string
}

variable "nginx_port" {
  description = "HTTPS port for Nginx"
  type        = number
  default     = 443
}

variable "backend_port" {
  description = "HTTP port for Apache backend servers"
  type        = number
  default     = 80
}

variable "ssh_cidr" {
  description = "Public IP CIDR allowed to access SSH"
  type        = string
}
