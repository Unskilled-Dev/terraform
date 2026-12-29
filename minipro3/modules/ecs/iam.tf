# ECS Task Execution Role 생성
resource "aws_iam_role" "myECSExecutionRole3" {
  name                  = "myECSExecutionRole3"
  force_detach_policies = true

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRole"
      Principal = { Service = "ecs-tasks.amazonaws.com" }
    }]
  })
}

# 이미지 pull과 CloudWatch Logs 기록
resource "aws_iam_role_policy_attachment" "myECSExecution3" {
  role       = aws_iam_role.myECSExecutionRole3.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}
