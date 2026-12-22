# Copyright (c) HashiCorp, Inc.
# SPDX-License-Identifier: MPL-2.0

# Variable declarations
variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "us-west-2"
}

variable "vpc_cidr_block" {
  description = "My VPC CIDR Block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_count" {
  description = "My EC2 Count"
  type        = number
  default     = 2
}

variable "enable_vpn_gateway" {
  description = "Create VPN Gateway"
  type        = bool
  default     = false
}

variable "private_subnets_cidr_blocks" {
  description = "Private Subnet CIDR Blocks"
  type        = list(string)
  default = [
    "10.0.101.0/24",
    "10.0.102.0/24",
    "10.0.103.0/24",
    "10.0.104.0/24",
    "10.0.105.0/24",
    "10.0.106.0/24",
    "10.0.107.0/24",
    "10.0.108.0/24",
  ]
}

variable "public_subnets_cidr_blocks" {
  description = "Public Subnet CIDR"
  default = [
    "10.0.1.0/24",
    "10.0.2.0/24",
    "10.0.3.0/24",
    "10.0.4.0/24",
    "10.0.5.0/24",
    "10.0.6.0/24",
    "10.0.7.0/24",
    "10.0.8.0/24",
  ]
}

variable "resource_tags" {
  description = "Resource Tags"
  type        = map(string)
  default = {
    project     = "project-alpha",
    environment = "dev"
  }
}

variable "ec2_instance_type" {
  description = "My EC2 Instance Type: "
  type        = string
}
