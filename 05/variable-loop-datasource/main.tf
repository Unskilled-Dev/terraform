provider "aws" {
  region = var.region
}

resource "aws_vpc" "main" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name     = "Main"
    Location = "Seoul"
  }
}

resource "aws_subnet" "subnets" {
  count             = length(data.aws_availability_zones.azs.names)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.vsubnet_cidr[count.index]
  availability_zone = data.aws_availability_zones.azs.names[count.index]

  tags = {
    Name = "Subnet-${count.index + 1}"
  }
}

moved {
  from = aws_subnet.subnet1
  to   = aws_subnet.subnets[0]
}
