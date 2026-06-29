#############################################
# VPC Outputs
#############################################

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.travelmemory_vpc.id
}

output "public_subnet_id" {
  description = "Public Subnet ID"
  value       = aws_subnet.public_subnet.id
}

output "private_subnet_id" {
  description = "Private Subnet ID"
  value       = aws_subnet.private_subnet.id
}

#############################################
# Security Groups
#############################################

output "web_security_group_id" {
  description = "Web Security Group ID"
  value       = aws_security_group.web_sg.id
}

output "db_security_group_id" {
  description = "Database Security Group ID"
  value       = aws_security_group.db_sg.id
}

#############################################
# EC2 Instances
#############################################

output "web_instance_id" {
  description = "Web Server Instance ID"
  value       = aws_instance.web_server.id
}

output "db_instance_id" {
  description = "Database Server Instance ID"
  value       = aws_instance.db_server.id
}

output "web_public_ip" {
  description = "Public IP of Web Server"
  value       = aws_instance.web_server.public_ip
}

output "web_private_ip" {
  description = "Private IP of Web Server"
  value       = aws_instance.web_server.private_ip
}

output "db_private_ip" {
  description = "Private IP of Database Server"
  value       = aws_instance.db_server.private_ip
}
