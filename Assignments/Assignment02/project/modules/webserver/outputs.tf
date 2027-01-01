output "instance_id" {
  description = "ID of the EC2 webserver instance"
  value       = aws_instance.webserver.id
}

output "public_ip" {
  description = "Public IP address of the EC2 webserver"
  value       = aws_instance.webserver.public_ip
}

output "private_ip" {
  description = "Private IP address of the EC2 webserver"
  value       = aws_instance.webserver.private_ip
}

output "availability_zone" {
  description = "Availability Zone of the EC2 instance"
  value       = aws_instance.webserver.availability_zone
}

output "key_name" {
  description = "EC2 key pair used by the webserver"
  value       = aws_instance.webserver.key_name
}
