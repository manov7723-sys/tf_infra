# ──────────────────────────────────────────────
# EC2 Outputs
# ──────────────────────────────────────────────
output "ec2_one_public_ip" {
  description = "Public IP of EC2 instance 1"
  value       = module.ec2.ec2_one_public_ip      # was module.ec2.public_ip
}

output "ec2_one_private_ip" {
  description = "Private IP of EC2 instance 1"
  value       = module.ec2.ec2_one_private_ip
}

output "ec2_two_public_ip" {
  description = "Public IP of EC2 instance 2"
  value       = module.ec2.ec2_two_public_ip
}

output "ec2_two_private_ip" {
  description = "Private IP of EC2 instance 2"
  value       = module.ec2.ec2_two_private_ip
}

# ──────────────────────────────────────────────
# RDS Outputs
# ──────────────────────────────────────────────
output "rds_endpoint" {
  description = "RDS connection endpoint"
  value       = module.rds.rds_endpoint           # ✅ was module.rds.endpoint
}

output "rds_port" {
  description = "RDS port"
  value       = module.rds.rds_port
}

output "rds_db_name" {
  description = "Database name"
  value       = module.rds.rds_db_name
}

# ──────────────────────────────────────────────
# SG Outputs
# ──────────────────────────────────────────────
output "ec2_one_sg_id" {
  description = "Security group ID for EC2 instance 1"
  value       = module.sg.ec2_one_sg_id           # ✅ was module.sg.sg_id
}

output "ec2_two_sg_id" {
  description = "Security group ID for EC2 instance 2"
  value       = module.sg.ec2_two_sg_id
}

output "rds_sg_id" {
  description = "Security group ID for RDS"
  value       = module.sg.rds_sg_id
}

output "alb_sg_id" {
  description = "Security group ID for ALB"
  value       = module.sg.alb_sg_id
}