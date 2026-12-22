# Provider 설정
provider "aws" {
  region = "us-east-2"
}

# EC2 인스턴스 AMI ID를 위한 Data Source 조회
# * Amazon Linux 2023 AMI
data "aws_ami" "amazonLinux" {
  most_recent = true

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-6.*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["137112412989"]
}

# MY SG
resource "aws_security_group" "mysg" {
  name        = "mysg"
  description = "Allow ssh inbound traffic and all outbound traffic"

  tags = {
    Name = "mysg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_ipv4" {
  security_group_id = aws_security_group.mysg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all" {
  security_group_id = aws_security_group.mysg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

# EC2 생성
resource "aws_instance" "myInstance" {
  ami                    = data.aws_ami.amazonLinux.id
  instance_type          = "t3.micro"
  key_name               = "mykeypair1"
  vpc_security_group_ids = [aws_security_group.mysg.id]


  tags = {
    Name = "myInstance"
  }
}

output "ami_id" {
  value       = aws_instance.myInstance.ami
  description = "Amazone Linux 2023 AMI ID"
}