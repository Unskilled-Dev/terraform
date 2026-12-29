locals {
  # buildspec imagedefinitions.json의 name과 같은 값
  container_name = "myWeb3"
}

resource "aws_ecs_cluster" "myCluster3" {
  name = "myCluster3"

  tags = {
    Name = "myCluster3"
  }
}

resource "aws_cloudwatch_log_group" "myTask3" {
  name              = "/ecs/myTask3"
  retention_in_days = 1
}

resource "aws_ecs_task_definition" "myTask3" {
  family                   = "myTask3"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = aws_iam_role.myECSExecutionRole3.arn

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "X86_64"
  }

  container_definitions = jsonencode([
    {
      name      = local.container_name
      image     = var.container_image
      essential = true
      portMappings = [
        {
          containerPort = 80
          protocol      = "tcp"
        }
      ]
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group         = aws_cloudwatch_log_group.myTask3.name
          awslogs-region        = var.aws_region
          awslogs-stream-prefix = local.container_name
        }
      }
    }
  ])

  tags = {
    Name = "myTask3"
  }

  depends_on = [aws_iam_role_policy_attachment.myECSExecution3]
}

resource "aws_ecs_service" "myService3" {
  name            = "myService3"
  cluster         = aws_ecs_cluster.myCluster3.id
  task_definition = aws_ecs_task_definition.myTask3.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  deployment_minimum_healthy_percent = 100
  deployment_maximum_percent         = 200

  network_configuration {
    subnets          = var.public_subnet_ids
    security_groups  = [var.ecs_security_group_id]
    assign_public_ip = true
  }

  load_balancer {
    target_group_arn = var.target_group_arn
    container_name   = local.container_name
    container_port   = 80
  }

  # 파이프라인이 만든 Task Definition 개정을 apply가 되돌리지 않는다
  lifecycle {
    ignore_changes = [task_definition]
  }

  depends_on = [aws_iam_role_policy_attachment.myECSExecution3]

  tags = {
    Name = "myService3"
  }
}
