# DB SG 생성
resource "aws_security_group" "myDBSG" {
  name        = "myDBSG"
  description = "Allow 3306"
  vpc_id      = var.vpc_id

  tags = {
    Name = "myDBSG"
  }
}

# EC2 SG에서만 TCP 3306 허용
resource "aws_vpc_security_group_ingress_rule" "myDBSG_3306" {
  security_group_id            = aws_security_group.myDBSG.id
  referenced_security_group_id = var.ec2_security_group_id
  from_port                    = 3306
  ip_protocol                  = "tcp"
  to_port                      = 3306
}

# DB SG 아웃바운드 설정
resource "aws_vpc_security_group_egress_rule" "myDBSG_allow_all" {
  security_group_id = aws_security_group.myDBSG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # 모든 프로토콜 허용
}

# DB Subnet Group 생성
resource "aws_db_subnet_group" "myDBSubnetGroup" {
  name       = "my-db-subnet-group"
  subnet_ids = var.private_subnet_ids
}

# DB Cluster 생성

# DB Instance 2개 생성
