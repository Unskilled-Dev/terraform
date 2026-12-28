provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "myTFstate" {
  bucket = var.mybucket_id
  force_destroy = true

  tags = {
    Name        = "myTFstate"
  }
}


terraform {
  backend "s3" {
    bucket = "mybucket-jth-0721"
    key    = "global/s3/terraform.tfstate"
    region = "us-east-2"
    use_lockfile = true
  }
}

