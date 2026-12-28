# AMI 조회
data "aws_ami" "myAMI" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
  }
}

# Launch Template 생성
resource "aws_launch_template" "myLT" {
  name_prefix            = "myLT-"
  image_id               = data.aws_ami.myAMI.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [var.ec2_security_group_id]

  metadata_options {
    http_tokens = "required"
  }

  iam_instance_profile {
    name = aws_iam_instance_profile.myEC2Profile.name
  }

  # 접속 주소와 Secret ARN 전달
  user_data = base64encode(templatefile("${path.module}/user_data.sh", {
    db_config = jsonencode({
      endpoint   = var.db_endpoint
      secret_arn = var.db_secret_arn
      region     = split(":", var.db_secret_arn)[3]
    })
    db_region = split(":", var.db_secret_arn)[3]
  }))
}

# ASG 생성
resource "aws_autoscaling_group" "myASG" {
  name_prefix         = "myASG-"
  vpc_zone_identifier = var.private_subnet_ids
  min_size            = 2
  desired_capacity    = 2
  max_size            = 4
  target_group_arns   = [var.target_group_arn]

  # 상태 검사
  health_check_type         = "ELB"
  health_check_grace_period = 300
  min_elb_capacity          = 2

  launch_template {
    id      = aws_launch_template.myLT.id
    version = aws_launch_template.myLT.latest_version
  }

  tag {
    key                 = "Name"
    value               = "myWeb"
    propagate_at_launch = true
  }
}
