output "alb_dns_name" {
  description = "웹 서비스 ALB의 DNS 이름"
  value       = aws_lb.myALB.dns_name
}

output "target_group_arn" {
  description = "ASG에 연결할 Target Group ARN"
  value       = aws_lb_target_group.myTG.arn

  # Listener가 Target Group에 연결된 후 ASG 생성
  depends_on = [aws_lb_listener.myListener]
}
