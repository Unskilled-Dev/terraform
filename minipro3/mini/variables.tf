variable "aws_region" {
  description = "AWS 리전"
  type        = string
  default     = "ap-northeast-2"
}

variable "pipeline_enabled" {
  description = "GitHub 연결이 AVAILABLE 상태가 된 후 CodePipeline 생성 여부"
  type        = bool
  default     = false
}
