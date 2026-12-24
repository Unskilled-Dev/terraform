output "alb_dns_name" {
  description = "웹 서비스 ALB의 DNS 이름"
  value       = aws_lb.myALB.dns_name
}

output "ec2_security_group_id" {
  description = "DB 보안 그룹의 MySQL 접속 허용 대상으로 사용할 EC2 보안 그룹 ID"
  value       = aws_security_group.myEC2SG.id
}
