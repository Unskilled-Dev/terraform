output "db_endpoint" {
  description = "MySQL 읽기 및 쓰기 접속 주소"
  value       = aws_rds_cluster.myDBCluster.endpoint
}

output "db_reader_endpoint" {
  description = "MySQL 읽기 전용 접속 주소"
  value       = aws_rds_cluster.myDBCluster.reader_endpoint
}

# STEP 7에서 EC2에 전달할 Secret ARN
output "db_secret_arn" {
  description = "Aurora가 관리하는 관리자 비밀번호의 Secrets Manager ARN"
  value       = aws_rds_cluster.myDBCluster.master_user_secret[0].secret_arn
  sensitive   = true
}
