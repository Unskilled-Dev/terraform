output "alb_url" {
  description = "웹 서버 테스트 페이지 접속 주소"
  value       = "http://${module.ec2.alb_dns_name}"
}

output "db_endpoint" {
  description = "MySQL 읽기 및 쓰기 접속 주소"
  value       = module.db.db_endpoint
}

output "db_reader_endpoint" {
  description = "MySQL 읽기 전용 접속 주소"
  value       = module.db.db_reader_endpoint
}
