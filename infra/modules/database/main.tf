# 1. DB Subnet Group (Required for RDS in a VPC)
resource "aws_db_subnet_group" "main" {
  name       = "${var.project_name}-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = { Name = "${var.project_name}-db-subnet-group" }
}

# 2. RDS MySQL Instance
resource "aws_db_instance" "mysql" {
  allocated_storage      = 20
  db_name                = var.db_name
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = var.instance_class
  username               = var.db_user
  password               = var.db_password
  parameter_group_name   = "default.mysql8.0"
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.db_sg_id]
  
  # Best practice for production
  multi_az               = true # High Availability
  skip_final_snapshot    = true # Set to false for real production
  publicly_accessible    = false

  tags = { Name = "${var.project_name}-rds" }
}