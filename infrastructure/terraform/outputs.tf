output "vpc_id" {
  description = "ID of created VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of all public subnets"

  value = [
    for key, subnet in aws_subnet.main :
    subnet.id if startswith(key, "public_")
  ]
}

output "private_subnet_ids" {
  description = "IDs of all private subnets"

  value = [
    for key, subnet in aws_subnet.main :
    subnet.id if startswith(key, "private_")
  ]
}