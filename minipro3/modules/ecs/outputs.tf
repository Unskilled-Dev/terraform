output "cluster_name" {
  description = "ECS Cluster 이름"
  value       = aws_ecs_cluster.myCluster3.name
}

output "service_name" {
  description = "ECS Service 이름"
  value       = aws_ecs_service.myService3.name
}

output "container_name" {
  description = "imagedefinitions.json과 맞출 컨테이너 이름"
  value       = local.container_name
}

output "task_definition_family" {
  description = "ECS Task Definition family"
  value       = aws_ecs_task_definition.myTask3.family
}

output "service_arn" {
  description = "CodePipeline 배포 대상 ECS Service ARN"
  value       = aws_ecs_service.myService3.arn
}

output "task_definition_arn_without_revision" {
  description = "CodePipeline이 개정을 생성할 ECS Task Definition ARN에서 개정을 제외한 값"
  value       = aws_ecs_task_definition.myTask3.arn_without_revision
}

output "execution_role_arn" {
  description = "CodePipeline의 iam:PassRole 대상 ECS Task Execution Role ARN"
  value       = aws_iam_role.myECSExecutionRole3.arn
}
