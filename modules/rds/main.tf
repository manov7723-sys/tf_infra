# ──────────────────────────────────────────────
# RDS Subnet Group
# ──────────────────────────────────────────────
resource "aws_db_subnet_group" "this" {
  name        = "${var.name}-rds-subnet-group"
  description = "Subnet group for RDS instance"
  subnet_ids  = var.subnet_ids

  tags = merge(var.tags, {
    Name = "${var.name}-rds-subnet-group"
  })
}

# ──────────────────────────────────────────────
# RDS Parameter Group
# ──────────────────────────────────────────────
resource "aws_db_parameter_group" "this" {
  name        = "${var.name}-rds-parameter-group"
  family      = "mysql8.0"
  description = "Parameter group for MySQL 8.0"

  parameter {
    name  = "character_set_server"
    value = "utf8mb4"
  }

  parameter {
    name  = "collation_server"
    value = "utf8mb4_unicode_ci"
  }

  tags = merge(var.tags, {
    Name = "${var.name}-rds-parameter-group"
  })
}

# ──────────────────────────────────────────────
# RDS MySQL Instance
# ──────────────────────────────────────────────
resource "aws_db_instance" "this" {
  identifier        = "${var.name}-mysql"
  engine            = "mysql"
  engine_version    = var.engine_version
  instance_class    = var.instance_class
  allocated_storage = var.allocated_storage
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password
  port     = var.db_port

  db_subnet_group_name   = aws_db_subnet_group.this.name
  parameter_group_name   = aws_db_parameter_group.this.name
  vpc_security_group_ids = var.security_group_ids

  multi_az               = var.multi_az
  publicly_accessible    = false
  deletion_protection    = var.deletion_protection
  skip_final_snapshot    = var.skip_final_snapshot
  final_snapshot_identifier = var.skip_final_snapshot ? null : "${var.name}-mysql-final-snapshot"

  backup_retention_period = var.backup_retention_period
  backup_window           = "03:00-04:00"
  maintenance_window      = "mon:04:00-mon:05:00"

  tags = merge(var.tags, {
    Name = "${var.name}-mysql"
  })
}