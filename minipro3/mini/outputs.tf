output "alb_url" {
  description = "웹 서버 테스트 페이지 접속 주소"
  value       = "http://${module.alb.alb_dns_name}"
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.myvpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public Subnet ID"
  value       = module.myvpc.public_subnet_ids
}

output "alb_security_group_id" {
  description = "ALB 보안 그룹 ID"
  value       = module.security.alb_security_group_id
}

output "ecs_security_group_id" {
  description = "ECS 보안 그룹 ID"
  value       = module.security.ecs_security_group_id
}

output "target_group_arn" {
  description = "ECS 서비스에 연결할 Target Group ARN"
  value       = module.alb.target_group_arn
}

output "ecr_repository_url" {
  description = "ECR Repository URL"
  value       = module.ecr.repository_url
}

output "ecs_cluster_name" {
  description = "ECS Cluster 이름"
  value       = module.ecs.cluster_name
}

output "ecs_service_name" {
  description = "ECS Service 이름"
  value       = module.ecs.service_name
}

output "container_name" {
  description = "imagedefinitions.json과 맞출 컨테이너 이름"
  value       = module.ecs.container_name
}

output "github_connection_arn" {
  description = "AWS 콘솔에서 승인할 GitHub 연결 ARN"
  value       = module.cicd.github_connection_arn
}

output "github_connection_status" {
  description = "Terraform이 마지막으로 확인한 GitHub 연결 상태"
  value       = module.cicd.github_connection_status
}
