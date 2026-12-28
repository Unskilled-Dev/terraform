# ALB SG 생성
resource "aws_security_group" "myALBSG" {
  name        = "myALBSG"
  description = "Allow HTTP from the internet"
  vpc_id      = var.vpc_id

  tags = {
    Name = "myALBSG"
  }
}

# 외부에서 TCP 80 허용
resource "aws_vpc_security_group_ingress_rule" "myALBSG_80" {
  security_group_id = aws_security_group.myALBSG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "myALBSG_allow_all" {
  security_group_id = aws_security_group.myALBSG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # 모든 프로토콜 허용
}

# EC2 SG 생성
resource "aws_security_group" "myEC2SG" {
  name        = "myEC2SG"
  description = "Allow 80 from ALB"
  vpc_id      = var.vpc_id

  tags = {
    Name = "myEC2SG"
  }
}

# ALB SG에서만 TCP 80 허용
resource "aws_vpc_security_group_ingress_rule" "myEC2SG_80" {
  security_group_id            = aws_security_group.myEC2SG.id
  referenced_security_group_id = aws_security_group.myALBSG.id
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

resource "aws_vpc_security_group_egress_rule" "myEC2SG_allow_all" {
  security_group_id = aws_security_group.myEC2SG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # 모든 프로토콜 허용
}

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
  referenced_security_group_id = aws_security_group.myEC2SG.id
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
