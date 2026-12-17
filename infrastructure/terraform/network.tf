resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name    = "data-platform-vpc"
    Project = "cloud-data-platform"
  }
}

locals {
  subnets = {
    public_a = {
      cidr = "10.0.1.0/24"
      az   = "eu-north-1a"
    }

    public_b = {
      cidr = "10.0.2.0/24"
      az   = "eu-north-1b"
    }

    private_a = {
      cidr = "10.0.11.0/24"
      az   = "eu-north-1a"
    }

    private_b = {
      cidr = "10.0.12.0/24"
      az   = "eu-north-1b"
    }
  }
}

resource "aws_subnet" "main" {
  for_each = local.subnets

  vpc_id            = aws_vpc.main.id
  cidr_block        = each.value.cidr
  availability_zone = each.value.az

  tags = {
    Name    = each.key
    Project = "cloud-data-platform"
  }
}