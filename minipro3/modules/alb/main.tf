# ALB 생성
resource "aws_lb" "myALB3" {
  name               = "myALB3"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.alb_security_group_id]
  subnets            = var.public_subnet_ids

  tags = {
    Name = "myALB3"
  }
}

# Target Group 생성
resource "aws_lb_target_group" "myTG3" {
  name        = "myTG3"
  target_type = "ip"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id

  # httpd 기본 페이지로 상태 확인
  health_check {
    path     = "/"
    protocol = "HTTP"
    matcher  = "200"
  }

  tags = {
    Name = "myTG3"
  }
}

# Listener 생성
resource "aws_lb_listener" "myListener3" {
  load_balancer_arn = aws_lb.myALB3.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.myTG3.arn
  }
}
