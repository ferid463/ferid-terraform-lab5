# Fayl 1 - AWS Provider və yaradılacaq resurslar
provider "aws" {
  region = var.region
}

# 1) VPC
resource "aws_vpc" "ferid_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "ferid-lab5-vpc"
  }
}

# 2) VPC daxilində Subnet
resource "aws_subnet" "ferid_subnet" {
  vpc_id            = aws_vpc.ferid_vpc.id
  cidr_block        = var.subnet_cidr
  availability_zone = "${var.region}a"

  tags = {
    Name = "ferid-lab5-subnet"
  }
}

# 3) VPC-yə bağlı Security Group
resource "aws_security_group" "ferid_sg" {
  name        = "ferid-lab5-sg"
  description = "Lab 5 security group"
  vpc_id      = aws_vpc.ferid_vpc.id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }


  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ferid-lab5-sg"
  }
}
