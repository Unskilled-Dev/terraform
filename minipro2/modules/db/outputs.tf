output "db_endpoint" {
  description = "MySQL 읽기 및 쓰기 접속 주소"
  value       = aws_rds_cluster.myDBCluster.endpoint
}

output "db_reader_endpoint" {
  description = "MySQL 읽기 전용 접속 주소"
  value       = aws_rds_cluster.myDBCluster.reader_endpoint
}
