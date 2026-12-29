output "vpc_id" {
  value = aws_vpc.myVPC3.id
}

output "public_subnet_ids" {
  value = [
    aws_subnet.myPubSN31.id,
    aws_subnet.myPubSN32.id
  ]
}
