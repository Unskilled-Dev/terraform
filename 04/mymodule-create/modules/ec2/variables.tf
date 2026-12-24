variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "subnet_id" {
  description = "Public Subnet ID"
  type        = string
}

variable "mysg_tag" {
  default = {
    Name = "mySG"
  }
}

variable "ec2_tag" {
  default = {
    Name = "myEC2"
  }
}
