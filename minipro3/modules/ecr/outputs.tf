output "repository_name" {
  description = "ECR Repository 이름"
  value       = aws_ecr_repository.myecr3.name
}

output "repository_url" {
  description = "ECR Repository URL"
  value       = aws_ecr_repository.myecr3.repository_url
}

output "repository_arn" {
  description = "CodeBuild 이미지 푸시 권한을 제한할 ECR Repository ARN"
  value       = aws_ecr_repository.myecr3.arn
}
