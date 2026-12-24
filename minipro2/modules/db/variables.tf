variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private Subnet ID"
  type        = list(string)
}

variable "ec2_security_group_id" {
  description = "EC2 보안 그룹 ID"
  type        = string
}
