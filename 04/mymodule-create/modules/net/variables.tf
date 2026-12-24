variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "vpc_tag" {
  default = {
    Name = "myVPC"
  }
}

variable "igw_tag" {
  default = {
    Name = "myIGW"
  }
}

variable "pubsn_cidr" {
  default = "10.0.1.0/24"
}

variable "pubsn_tag" {
  default = {
    Name = "myPubSN"
  }
}

variable "pubrt_tag" {
  default = {
    Name = "myPubRT"
  }
}
