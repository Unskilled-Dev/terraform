variable "aws_region" {
  description = "로그를 보낼 AWS 리전"
  type        = string
}

variable "public_subnet_ids" {
  description = "Fargate 태스크를 배치할 Public Subnet ID"
  type        = list(string)
}

variable "ecs_security_group_id" {
  description = "ECS 보안 그룹 ID"
  type        = string
}

variable "target_group_arn" {
  description = "ECS 서비스에 연결할 Target Group ARN"
  type        = string
}

variable "container_image" {
  description = "최초 기동에 사용할 공식 공개 httpd 이미지"
  type        = string
  default     = "public.ecr.aws/docker/library/httpd:2.4"
}
