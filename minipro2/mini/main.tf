provider "aws" {
  region = "ap-northeast-2"
}

module "myvpc" {
  source = "../modules/net/"
}

# 보안 그룹 생성
module "security" {
  source = "../modules/security"

  vpc_id = module.myvpc.vpc_id
}

# ALB 생성
module "alb" {
  source = "../modules/alb"

  vpc_id                = module.myvpc.vpc_id
  public_subnet_ids     = module.myvpc.public_subnet_ids
  alb_security_group_id = module.security.alb_security_group_id

  # 인터넷 게이트웨이와 라우팅 준비 후 ALB 생성
  depends_on = [module.myvpc]
}

# EC2와 Target Group 연결
module "ec2" {
  source = "../modules/ec2"

  private_subnet_ids    = module.myvpc.private_subnet_ids
  ec2_security_group_id = module.security.ec2_security_group_id
  target_group_arn      = module.alb.target_group_arn
  db_endpoint           = module.db.db_endpoint
  db_secret_arn         = module.db.db_secret_arn

  # 네트워크 생성 후 EC2 시작
  depends_on = [module.myvpc]
}

module "db" {
  source = "../modules/db"

  private_subnet_ids   = module.myvpc.private_subnet_ids
  db_security_group_id = module.security.db_security_group_id
}
