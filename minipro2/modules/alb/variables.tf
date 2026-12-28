variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public Subnet ID"
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "ALB 보안 그룹 ID"
  type        = string
}
