variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public Subnet ID"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private Subnet ID"
  type        = list(string)
}

variable "instance_type" {
  description = "웹 서버용 x86_64 EC2 인스턴스 유형"
  type        = string
  default     = "t3.micro"
}
