output "vpc_id" {
  description = "ID of the VPC used by the networking module"
  value       = var.vpc_id
}

output "subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.myapp_subnet.id
}

output "igw_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.myapp_igw.id
}

output "route_table_id" {
  description = "ID of the VPC main route table"
  value       = aws_default_route_table.myapp_default_route_table.id
}
