output "github_connection_arn" {
  description = "AWS 콘솔에서 승인할 GitHub 연결 ARN"
  value       = aws_codeconnections_connection.github.arn
}

output "github_connection_status" {
  description = "Terraform이 마지막으로 확인한 GitHub 연결 상태"
  value       = aws_codeconnections_connection.github.connection_status
}
