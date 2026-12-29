terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  # cat ~/.aws/config
  shared_config_files = ["~/.aws/config"]
  # cat ~/.aws/credentials
  shared_credentials_files = ["~/.aws/credentials"]
  # aws configure list-profiles
  profile = "default"
}
