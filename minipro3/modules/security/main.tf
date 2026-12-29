# ALB SG 생성
resource "aws_security_group" "myALBSG3" {
  name        = "myALBSG3"
  description = "Allow HTTP from the internet"
  vpc_id      = var.vpc_id

  tags = {
    Name = "myALBSG3"
  }
}

# 외부에서 TCP 80 허용
resource "aws_vpc_security_group_ingress_rule" "myALBSG3_80" {
  security_group_id = aws_security_group.myALBSG3.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "myALBSG3_allow_all" {
  security_group_id = aws_security_group.myALBSG3.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

# ECS SG 생성
resource "aws_security_group" "myECSSG3" {
  name        = "myECSSG3"
  description = "Allow 80 from ALB"
  vpc_id      = var.vpc_id

  tags = {
    Name = "myECSSG3"
  }
}

# ALB SG에서만 TCP 80 허용
resource "aws_vpc_security_group_ingress_rule" "myECSSG3_80" {
  security_group_id            = aws_security_group.myECSSG3.id
  referenced_security_group_id = aws_security_group.myALBSG3.id
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

resource "aws_vpc_security_group_egress_rule" "myECSSG3_allow_all" {
  security_group_id = aws_security_group.myECSSG3.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
