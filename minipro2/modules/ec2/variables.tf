variable "private_subnet_ids" {
  description = "Private Subnet ID"
  type        = list(string)
}

variable "instance_type" {
  description = "웹 서버용 x86_64 EC2 인스턴스 유형"
  type        = string
  default     = "t3.micro"
}

variable "ec2_security_group_id" {
  description = "EC2 보안 그룹 ID"
  type        = string
}

variable "target_group_arn" {
  description = "ASG에 연결할 Target Group ARN"
  type        = string
}

variable "db_endpoint" {
  description = "Aurora 클러스터 접속 주소"
  type        = string
}

variable "db_secret_arn" {
  description = "Aurora가 관리하는 DB Secret ARN"
  type        = string
  sensitive   = true
}
