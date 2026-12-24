# ALB SG 생성
resource "aws_security_group" "myALBSG" {
  name        = "myALBSG"
  description = "Allow HTTP from the internet"
  vpc_id      = var.vpc_id

  tags = {
    Name = "myALBSG"
  }
}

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

# ALB 생성
resource "aws_lb" "myALB" {
  name               = "myALB"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.myALBSG.id]
  subnets            = var.public_subnet_ids
}

# Target Group 생성
resource "aws_lb_target_group" "myTG" {
  name        = "myTG"
  target_type = "instance"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id

  health_check {
    path = "/index.php"
  }
}

# Listener 생성
resource "aws_lb_listener" "myListener" {
  load_balancer_arn = aws_lb.myALB.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.myTG.arn
  }
}

# AMI 조회
data "aws_ami" "myAMI" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
  }
}

# Launch Template 생성
resource "aws_launch_template" "myLT" {
  name_prefix            = "myLT-"
  image_id               = data.aws_ami.myAMI.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.myEC2SG.id]

  metadata_options {
    http_tokens = "required"
  }

  user_data = filebase64("${path.module}/user_data.sh")
}

# ASG 생성
resource "aws_autoscaling_group" "myASG" {
  name_prefix         = "myASG-"
  vpc_zone_identifier = var.private_subnet_ids
  min_size            = 2
  desired_capacity    = 2
  max_size            = 2
  target_group_arns   = [aws_lb_target_group.myTG.arn]

  # 상태 검사
  health_check_type         = "ELB"
  health_check_grace_period = 300
  min_elb_capacity          = 2

  launch_template {
    id      = aws_launch_template.myLT.id
    version = aws_launch_template.myLT.latest_version
  }

  tag {
    key                 = "Name"
    value               = "myWeb"
    propagate_at_launch = true
  }

  # Listener 및 SG 규칙 생성 후 시작
  depends_on = [
    aws_lb_listener.myListener,
    aws_vpc_security_group_egress_rule.myALBSG_allow_all,
    aws_vpc_security_group_ingress_rule.myEC2SG_80,
    aws_vpc_security_group_egress_rule.myEC2SG_allow_all
  ]
}
