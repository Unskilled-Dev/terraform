output "vpc_id" {
  value = module.myvpc.vpc_id
}

output "public_ip" {
  value = module.myec2.public_ip
}

output "ec2_url" {
  value = "http://${module.myec2.public_ip}"
}
