output "vpc_id" {
  description = "ID of created VPC"
  value       = aws_vpc.main.id
}

output "subnets" {
  description = "IDs of all created Subnets"

  value = {
    for key, subnet in aws_subnet.main :
    key => {
      name   = subnet.id
      subnet = subnet.cidr_block
    }
  }
}