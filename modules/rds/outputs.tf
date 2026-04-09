# ──────────────────────────────────────────────
# RDS Outputs
# ──────────────────────────────────────────────
output "rds_instance_id" {
  description = "RDS instance ID"
  value       = aws_db_instance.this.id
}

output "rds_endpoint" {
  description = "RDS connection endpoint"
  value       = aws_db_instance.this.endpoint
}

output "rds_port" {
  description = "RDS port"
  value       = aws_db_instance.this.port
}

output "rds_db_name" {
  description = "Database name"
  value       = aws_db_instance.this.db_name
}

output "rds_username" {
  description = "Master username"
  value       = aws_db_instance.this.username
  sensitive   = true
}