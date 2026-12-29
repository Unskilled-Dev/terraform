# ECR 생성. 실습 종료 시 이미지가 남아 있어도 삭제한다.
resource "aws_ecr_repository" "myecr3" {
  name                 = "myecr3"
  image_tag_mutability = "MUTABLE"
  force_delete         = true

  tags = {
    Name = "myecr3"
  }
}

# 최근 이미지 5개만 유지
resource "aws_ecr_lifecycle_policy" "myecr3" {
  repository = aws_ecr_repository.myecr3.name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description  = "Keep last 5 images"
        selection = {
          tagStatus   = "any"
          countType   = "imageCountMoreThan"
          countNumber = 5
        }
        action = {
          type = "expire"
        }
      }
    ]
  })
}
