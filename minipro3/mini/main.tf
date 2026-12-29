module "myvpc" {
  source = "../modules/net"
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

module "ecr" {
  source = "../modules/ecr"
}

# ALB Listener와 네트워크 준비 후 ECS Service 생성
module "ecs" {
  source = "../modules/ecs"

  aws_region            = var.aws_region
  public_subnet_ids     = module.myvpc.public_subnet_ids
  ecs_security_group_id = module.security.ecs_security_group_id
  target_group_arn      = module.alb.target_group_arn

  depends_on = [module.alb, module.myvpc]
}

module "cicd" {
  source = "../modules/cicd"

  aws_region        = var.aws_region
  pipeline_enabled  = var.pipeline_enabled
  github_repository = "Unskilled-Dev/terraform"
  github_branch     = "main"

  ecr = {
    repository_arn = module.ecr.repository_arn
    repository_url = module.ecr.repository_url
  }

  ecs = {
    cluster_name                         = module.ecs.cluster_name
    service_name                         = module.ecs.service_name
    service_arn                          = module.ecs.service_arn
    task_definition_arn_without_revision = module.ecs.task_definition_arn_without_revision
    execution_role_arn                   = module.ecs.execution_role_arn
    container_name                       = module.ecs.container_name
  }
}
