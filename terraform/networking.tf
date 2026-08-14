#############################################
# VPC
#############################################

resource "aws_vpc" "travelmemory_vpc" {

  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-vpc"
  }
}

#############################################
# Internet Gateway
#############################################

resource "aws_internet_gateway" "igw" {

  vpc_id = aws_vpc.travelmemory_vpc.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}

#############################################
# Public Subnet
#############################################

resource "aws_subnet" "public_subnet" {

  vpc_id                  = aws_vpc.travelmemory_vpc.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet"
  }
}

#############################################
# Private Subnet
#############################################

resource "aws_subnet" "private_subnet" {

  vpc_id            = aws_vpc.travelmemory_vpc.id
  cidr_block        = var.private_subnet_cidr
  availability_zone = var.availability_zone

  tags = {
    Name = "${var.project_name}-private-subnet"
  }
}

#############################################
# NAT Gateway Elastic IP
#############################################

resource "aws_eip" "nat_eip" {

  domain = "vpc"

  tags = {
    Name = "${var.project_name}-nat-eip"
  }
}

#############################################
# NAT Gateway
#############################################

resource "aws_nat_gateway" "nat" {

  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_subnet.id

  depends_on = [
    aws_internet_gateway.igw
  ]

  tags = {
    Name = "${var.project_name}-nat"
  }
}

#############################################
# Public Route Table
#############################################

resource "aws_route_table" "public_rt" {

  vpc_id = aws_vpc.travelmemory_vpc.id

  route {

    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "${var.project_name}-public-rt"
  }
}

#############################################
# Public Route Table Association
#############################################

resource "aws_route_table_association" "public_assoc" {

  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

#############################################
# Private Route Table
#############################################

resource "aws_route_table" "private_rt" {

  vpc_id = aws_vpc.travelmemory_vpc.id

  route {

    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }

  tags = {
    Name = "${var.project_name}-private-rt"
  }
}

#############################################
# Private Route Table Association
#############################################

resource "aws_route_table_association" "private_assoc" {

  subnet_id      = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_rt.id
}