provider "aws" {
  region = "us-east-2"
}

module "myvpc" {
  source = "./modules/net"
}

module "myec2" {
  source    = "./modules/ec2"
  vpc_id    = module.myvpc.vpc_id
  subnet_id = module.myvpc.subnet_id
}

