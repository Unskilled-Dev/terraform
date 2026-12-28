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
  vpc_security_group_ids = [var.db_security_group_id]

  # 실습용 DB 삭제 설정
  storage_encrypted   = true
  skip_final_snapshot = true
  deletion_protection = false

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
