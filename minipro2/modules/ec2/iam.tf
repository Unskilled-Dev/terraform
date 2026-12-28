# EC2 역할 생성
resource "aws_iam_role" "myEC2Role" {
  name_prefix = "myEC2Role-"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRole"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}

# 현재 DB Secret만 읽기 허용
resource "aws_iam_role_policy" "myDBSecretRead" {
  name = "myDBSecretRead"
  role = aws_iam_role.myEC2Role.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "secretsmanager:GetSecretValue"
      Resource = var.db_secret_arn
    }]
  })
}

# EC2에 역할을 연결할 프로파일 생성
resource "aws_iam_instance_profile" "myEC2Profile" {
  name_prefix = "myEC2Profile-"
  role        = aws_iam_role.myEC2Role.name

  depends_on = [aws_iam_role_policy.myDBSecretRead]
}
