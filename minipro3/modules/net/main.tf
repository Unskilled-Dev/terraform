# VPC 생성
resource "aws_vpc" "myVPC3" {
  cidr_block           = "10.3.0.0/16"
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = var.vpc_tag
}

# IGW 생성
resource "aws_internet_gateway" "myIGW3" {
  vpc_id = aws_vpc.myVPC3.id
  tags   = var.myigw_tag
}

# Public Subnet 생성
resource "aws_subnet" "myPubSN31" {
  vpc_id                  = aws_vpc.myVPC3.id
  cidr_block              = "10.3.1.0/24"
  availability_zone       = "ap-northeast-2a"
  map_public_ip_on_launch = true

  tags = var.mypubsn31_tag
}

resource "aws_subnet" "myPubSN32" {
  vpc_id                  = aws_vpc.myVPC3.id
  cidr_block              = "10.3.2.0/24"
  availability_zone       = "ap-northeast-2c"
  map_public_ip_on_launch = true

  tags = var.mypubsn32_tag
}

# Public Route Table 생성 및 연결
resource "aws_route_table" "myPubRT3" {
  vpc_id = aws_vpc.myVPC3.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myIGW3.id
  }

  tags = var.mypubrt_tag
}

resource "aws_route_table_association" "myPubRTassoc31" {
  subnet_id      = aws_subnet.myPubSN31.id
  route_table_id = aws_route_table.myPubRT3.id
}

resource "aws_route_table_association" "myPubRTassoc32" {
  subnet_id      = aws_subnet.myPubSN32.id
  route_table_id = aws_route_table.myPubRT3.id
}
