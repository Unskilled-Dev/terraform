# DB SG 생성
resource "aws_security_group" "myDBSG" {
  name        = "myDBSG"
  description = "Allow 3306"
  vpc_id      = var.vpc_id

  tags = {
    Name = "myDBSG"
  }
}

# EC2 SG에서만 TCP 3306 허용
resource "aws_vpc_security_group_ingress_rule" "myDBSG_3306" {
  security_group_id            = aws_security_group.myDBSG.id
  referenced_security_group_id = var.ec2_security_group_id
  from_port                    = 3306
  ip_protocol                  = "tcp"
  to_port                      = 3306
}

# DB SG 아웃바운드 설정
resource "aws_vpc_security_group_egress_rule" "myDBSG_allow_all" {
  security_group_id = aws_security_group.myDBSG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # 모든 프로토콜 허용
}

# DB Subnet Group 생성
resource "aws_db_subnet_group" "myDBSubnetGroup" {
  name       = "my-db-subnet-group"
  subnet_ids = var.private_subnet_ids
}

# DB Cluster 생성
resource "aws_rds_cluster" "myDBCluster" {
  cluster_identifier = "mydb-cluster"
  engine             = "aurora-mysql"
  database_name      = "mydb"
  master_username    = "admin"

  # 관리자 비밀번호 자동 관리
  manage_master_user_password = true

  # DB Subnet Group 및 SG 연결
  db_subnet_group_name   = aws_db_subnet_group.myDBSubnetGroup.name
  vpc_security_group_ids = [aws_security_group.myDBSG.id]

  # 저장 데이터 암호화 및 삭제 전 백업
  storage_encrypted         = true
  final_snapshot_identifier = "mydb-cluster-final"

  tags = {
    Name = "myDBCluster"
  }
}

# DB Instance 1 생성
resource "aws_rds_cluster_instance" "myDB1" {
  identifier          = "mydb1"
  cluster_identifier  = aws_rds_cluster.myDBCluster.id
  engine              = aws_rds_cluster.myDBCluster.engine
  instance_class      = var.db_instance_class
  availability_zone   = "ap-northeast-2a"
  publicly_accessible = false

  tags = {
    Name = "myDB1"
  }
}

# DB Instance 2 생성
resource "aws_rds_cluster_instance" "myDB2" {
  identifier          = "mydb2"
  cluster_identifier  = aws_rds_cluster.myDBCluster.id
  engine              = aws_rds_cluster.myDBCluster.engine
  instance_class      = var.db_instance_class
  availability_zone   = "ap-northeast-2c"
  publicly_accessible = false

  # DB 1을 먼저 생성
  depends_on = [aws_rds_cluster_instance.myDB1]

  tags = {
    Name = "myDB2"
  }
}
