variable "private_subnet_ids" {
  description = "Private Subnet ID"
  type        = list(string)
}

variable "db_security_group_id" {
  description = "DB 보안 그룹 ID"
  type        = string
}

variable "db_instance_class" {
  description = "DB 인스턴스 두 대에 사용할 사양"
  type        = string
  default     = "db.t4g.medium"
}
