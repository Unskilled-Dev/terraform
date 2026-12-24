# SG 생성
resource "aws_security_group" "mySG" {
  name        = "mySG"
  description = "Allow 22, 80 inbound traffic and all outbound traffic"
  vpc_id      = var.vpc_id
  tags        = var.mysg_tag
}

resource "aws_vpc_security_group_ingress_rule" "SG_in_22" {
  security_group_id = aws_security_group.mySG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "SG_in_80" {
  security_group_id = aws_security_group.mySG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.mySG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

# keypair 생성
resource "aws_key_pair" "dev" {
  key_name   = "dev-key"
  public_key = file("~/.ssh/id_ed25519.pub")
}

# AMI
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
# EC2

resource "aws_instance" "myEC2" {
  ami                         = data.aws_ami.myAMI.id
  instance_type               = "t3.micro"
  key_name                    = "dev-key"
  security_groups             = [aws_security_group.mySG.id]
  subnet_id                   = var.subnet_id
  user_data_replace_on_change = true
  user_data                   = file("user_data.sh")
  tags                        = var.ec2_tag
}

