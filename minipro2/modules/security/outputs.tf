# 인바운드와 아웃바운드 규칙 생성 후 SG ID 전달
output "alb_security_group_id" {
  value = aws_security_group.myALBSG.id

  depends_on = [
    aws_vpc_security_group_ingress_rule.myALBSG_80,
    aws_vpc_security_group_egress_rule.myALBSG_allow_all
  ]
}

output "ec2_security_group_id" {
  value = aws_security_group.myEC2SG.id

  depends_on = [
    aws_vpc_security_group_ingress_rule.myEC2SG_80,
    aws_vpc_security_group_egress_rule.myEC2SG_allow_all
  ]
}

output "db_security_group_id" {
  value = aws_security_group.myDBSG.id

  depends_on = [
    aws_vpc_security_group_ingress_rule.myDBSG_3306,
    aws_vpc_security_group_egress_rule.myDBSG_allow_all
  ]
}
