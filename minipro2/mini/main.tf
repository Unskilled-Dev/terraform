provider "aws" {
  region = "ap-northeast-2"
}

module "myvpc" {
  source = "../modules/net/"
}

module "ec2" {
  source = "../modules/ec2"

  vpc_id             = module.myvpc.vpc_id
  public_subnet_ids  = module.myvpc.public_subnet_ids
  private_subnet_ids = module.myvpc.private_subnet_ids

  # 네트워크 생성 후 EC2 시작
  depends_on = [module.myvpc]
}

module "db" {
  source = "../modules/db"

  vpc_id                = module.myvpc.vpc_id
  private_subnet_ids    = module.myvpc.private_subnet_ids
  ec2_security_group_id = module.ec2.ec2_security_group_id
}
