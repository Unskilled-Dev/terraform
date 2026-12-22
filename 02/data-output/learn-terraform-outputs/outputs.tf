# Copyright (c) HashiCorp, Inc.
# SPDX-License-Identifier: MPL-2.0

# Output declarations
output "vpc_id" {
  description = "ID of project VPC"
  value       = module.vpc.vpc_id
}

output "lb_dns_name" {
  value = module.elb_http.elb_dns_name
}

output "lb_url" {
  description = "URL of load balancer"
  value       = "http://${module.elb_http.elb_dns_name}/"
}

output "instances" {
  value = module.ec2_instances.instance.ids
}

output "instance_count" {
  value = length(module.ec2_instances.instance_ids)
}