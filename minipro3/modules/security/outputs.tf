# 인바운드와 아웃바운드 규칙 생성 후 SG ID 전달
output "alb_security_group_id" {
  value = aws_security_group.myALBSG3.id

  depends_on = [
    aws_vpc_security_group_ingress_rule.myALBSG3_80,
    aws_vpc_security_group_egress_rule.myALBSG3_allow_all
  ]
}

output "ecs_security_group_id" {
  value = aws_security_group.myECSSG3.id

  depends_on = [
    aws_vpc_security_group_ingress_rule.myECSSG3_80,
    aws_vpc_security_group_egress_rule.myECSSG3_allow_all
  ]
}
