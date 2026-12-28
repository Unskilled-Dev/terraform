variable "region" {
  type    = string
  default = "us-east-2"
}

variable "vpc_cidr" {
  type    = string
  default = "190.160.0.0/16"
}

variable "vsubnet_cidr" {
  type    = list(string)
  default = ["190.160.1.0/24", "190.160.2.0/24", "190.160.3.0/24"]
}

data "aws_availability_zones" "azs" {
  state = "available"

  filter {
    name   = "zone-type"
    values = ["availability-zone"]
  }

  lifecycle {
    postcondition {
      condition     = length(self.names) == length(var.vsubnet_cidr)
      error_message = "Provide one subnet CIDR for each available Availability Zone."
    }
  }
}
