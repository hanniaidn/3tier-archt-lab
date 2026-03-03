# Database Tier 
# Amazon RDS Primary in one AZ and Standby in another, 
# both connected through a Single DB Endpoint (RDS multi AZ deployment)

# DB Subnet Group --> tells RDS which subnets to use
resource "aws_db_subnet_group" "main" {
  name       = "${var.project_name}-db-subnet-group"
  subnet_ids = [aws_subnet.private_db_1.id, aws_subnet.private_db_2.id]
  tags       = { Name = "${var.project_name}-db-subnet-group" }
}

# RDS MySQL instance with multi AZ --> primary + standby
resource "aws_db_instance" "main" {
  identifier             = "${var.project_name}-db"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"   
  allocated_storage      = 20
  db_name                = "appdb"
  username               = "admin"
  password               = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.database.id]
  multi_az               = true   # this creates primary + standby automatically
  skip_final_snapshot    = true   # OK for a lab; never for real production
  tags                   = { Name = "${var.project_name}-db" }
}
