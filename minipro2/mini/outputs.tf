output "alb_url" {
  description = "웹 서버 테스트 페이지 접속 주소"
  value       = "http://${module.ec2.alb_dns_name}"
}
