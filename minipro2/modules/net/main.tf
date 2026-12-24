# VPC 생성
resource "aws_vpc" "myVPC" {
  cidr_block           = "10.0.0.0/16"
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  tags = var.vpc_tag
}

# IGW 생성
resource "aws_internet_gateway" "myIGW" {
  vpc_id = aws_vpc.myVPC.id
  tags = var.myigw_tag
}

# Public Subnet 생성
resource "aws_subnet" "myPubSN1" {
  vpc_id                  = aws_vpc.myVPC.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-northeast-2a"
  map_public_ip_on_launch = true

  tags = var.mypubsn1_tag
}

resource "aws_subnet" "myPubSN2" {
  vpc_id                  = aws_vpc.myVPC.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "ap-northeast-2c"
  map_public_ip_on_launch = true

  tags = var.mypubsn2_tag
}

# Private Subnet 생성
resource "aws_subnet" "myPriSN1" {
  vpc_id                  = aws_vpc.myVPC.id
  cidr_block              = "10.0.11.0/24"
  availability_zone       = "ap-northeast-2a"
  tags = var.myprisn1
}

resource "aws_subnet" "myPriSN2" {
  vpc_id                  = aws_vpc.myVPC.id
  cidr_block              = "10.0.12.0/24"
  availability_zone       = "ap-northeast-2c"
  tags = var.myprisn2
}

# Elastic IP 생성
resource "aws_eip" "myEIP1" {
  domain   = "vpc"
}

resource "aws_eip" "myEIP2" {
  domain   = "vpc"
}

# NAT Gateway 생성
resource "aws_nat_gateway" "myNATGW1" {
  allocation_id = aws_eip.myEIP1.id
  subnet_id     = aws_subnet.myPubSN1.id
  tags = var.mynatgw1

  # IGW 생성 후 연결
  depends_on = [aws_internet_gateway.myIGW]
}

resource "aws_nat_gateway" "myNATGW2" {
  allocation_id = aws_eip.myEIP2.id
  subnet_id     = aws_subnet.myPubSN2.id
  tags = var.mynatgw2

  # IGW 생성 후 연결
  depends_on = [aws_internet_gateway.myIGW]
}

# Public Route Table 생성 및 연결
resource "aws_route_table" "myPubRT" {
  vpc_id = aws_vpc.myVPC.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myIGW.id
  }

  tags = var.mypubrt
}

resource "aws_route_table_association" "myPubRTassoc1" {
  subnet_id      = aws_subnet.myPubSN1.id
  route_table_id = aws_route_table.myPubRT.id
}

resource "aws_route_table_association" "myPubRTassoc2" {
  subnet_id      = aws_subnet.myPubSN2.id
  route_table_id = aws_route_table.myPubRT.id
}

# Private Route Table 생성
resource "aws_route_table" "myPriRT1" {
  vpc_id = aws_vpc.myVPC.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.myNATGW1.id
  }

  tags = var.myprirt1
}

resource "aws_route_table" "myPriRT2" {
  vpc_id = aws_vpc.myVPC.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.myNATGW2.id
  }

  tags = var.myprirt2
}

# Private Route Table 연결
resource "aws_route_table_association" "myPriRTassoc1" {
  subnet_id      = aws_subnet.myPriSN1.id
  route_table_id = aws_route_table.myPriRT1.id
}

resource "aws_route_table_association" "myPriRTassoc2" {
  subnet_id      = aws_subnet.myPriSN2.id
  route_table_id = aws_route_table.myPriRT2.id
}
