#######################################
# Security Group
# EC2 인스턴스 생성
# * keypair
# * user_data
#######################################

# 1. Security Group
resource "aws_security_group" "mySG" {
  name        = "mySG"
  description = "Allow 80, 22 inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.myVPC.id

  tags = {
    Name = "mySG"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_80" {
  security_group_id = aws_security_group.mySG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_22" {
  security_group_id = aws_security_group.mySG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all" {
  security_group_id = aws_security_group.mySG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

# 2. EC2 인스턴스 생성
#
# * myVPC/myPubSN
# * keypair
# * user_data
data "aws_ami" "myAMI" {
  most_recent = true

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*.0-kernel-6.18-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["137112412989"] # Canonical
}

resource "aws_key_pair" "mykeypair2" {
  key_name   = "mykeypair2"
  public_key = file("~/.ssh/id_rsa.pub")
}

resource "aws_instance" "myPubEC2" {
  ami                         = data.aws_ami.myAMI.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.myPubSN.id
  associate_public_ip_address = true
  key_name                    = aws_key_pair.mykeypair2.key_name
  vpc_security_group_ids      = [aws_security_group.mySG.id]


  user_data_replace_on_change = true
  user_data                   = <<-EOF
      #!/bin/bash
      dnf install -y httpd
      echo "My WEB" > /var/www/html/index.html
      systemctl start httpd
      EOF

  tags = {
    Name = "myPubEC2"
  }
}
