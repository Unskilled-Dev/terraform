output "vpc_id" {
  value = module.myvpc.vpc_id
}

output "subnet_id" {
  value = module.myvpc.subnet_id
}

output "public_ip" {
  value = module.ec2.public_ip
}

output "ec2_url" {
  value = "http://${module.ec2.public_ip}"
}

output "ec2_ssh" {
  value = "ssh -i ~/.ssh/id_rsa ec2-user@${module.ec2.public_ip}"
}
