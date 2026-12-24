variable "aws_region" {
  default = "us-east-2"
}

variable "mySG_TG_tag" {
  default = {
    Name = "mySG_TG"
  }
}

variable "http_port" {
  default = 80
}

variable "mySG_TG_80_tag" {
  default = {
    Name = "mySG_TG_80"
  }
}

variable "mySG_TG_all_tag" {
  default = {
    Name = "mySG_TG_out"
  }
}

variable "myLT_instance_type" {
  default = "t3.micro"
}

variable "myASG_min" {
  default = 2
}

variable "myASG_max" {
  default = 2
}
