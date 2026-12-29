variable "aws_region" {
  description = "CI/CD 리소스를 배치할 AWS 리전"
  type        = string
}

variable "pipeline_enabled" {
  description = "GitHub 연결 승인 후 CodePipeline 생성 여부"
  type        = bool
}

variable "github_repository" {
  description = "소스 저장소의 GitHub 소유자와 저장소 이름"
  type        = string
}

variable "github_branch" {
  description = "푸시를 감지할 GitHub 브랜치"
  type        = string
}

variable "ecr" {
  description = "CodeBuild가 이미지를 푸시할 ECR 저장소"
  type = object({
    repository_arn = string
    repository_url = string
  })
}

variable "ecs" {
  description = "CodePipeline이 이미지를 배포할 ECS 서비스와 태스크 정보"
  type = object({
    cluster_name                         = string
    service_name                         = string
    service_arn                          = string
    task_definition_arn_without_revision = string
    execution_role_arn                   = string
    container_name                       = string
  })
}
