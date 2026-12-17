output "vpc_id" {
  description = "Created VPC with ID"
  value       = aws_vpc.main.id
}