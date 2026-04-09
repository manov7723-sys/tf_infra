# ──────────────────────────────────────────────
# Common
# ──────────────────────────────────────────────
variable "name" {
  description = "Name prefix for all resources"
  type        = string
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
}

# ──────────────────────────────────────────────
# VPC
# ──────────────────────────────────────────────
variable "cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "azs" {
  description = "List of availability zones"
  type        = list(string)
}

variable "public_subnets" {
  description = "List of public subnet CIDRs"
  type        = list(string)
}

variable "private_subnets" {
  description = "List of private subnet CIDRs"
  type        = list(string)
}

# ──────────────────────────────────────────────
# EC2
# ──────────────────────────────────────────────
variable "key_name" {
  description = "EC2 key pair name for SSH access"
  type        = string
}

variable "ec2_one_ami" {
  description = "AMI ID for EC2 instance 1"
  type        = string
}

variable "ec2_one_instance_type" {
  description = "Instance type for EC2 instance 1"
  type        = string
  default     = "t3.xlarge"
}

variable "ec2_one_volume_size" {
  description = "Root volume size in GB for EC2 instance 1"
  type        = number
  default     = 20
}

variable "ec2_two_ami" {
  description = "AMI ID for EC2 instance 2"
  type        = string
}

variable "ec2_two_instance_type" {
  description = "Instance type for EC2 instance 2"
  type        = string
  default     = "t3.micro"
}

variable "ec2_two_volume_size" {
  description = "Root volume size in GB for EC2 instance 2"
  type        = number
  default     = 20
}

#----------------------------------------------
# ALB
#----------------------------------------------

variable "target_port" {
  description = "Target port for ALB"
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "Health check path"
  type        = string
  default     = "/"
}

variable "enable_deletion_protection" {
  description = "Enable deletion protection"
  type        = bool
  default     = false
}

# ──────────────────────────────────────────────
# RDS
# ──────────────────────────────────────────────
variable "engine" {
  description = "Database engine (mysql, postgres)"
  type        = string
}

variable "engine_version" {
  description = "Database engine version"
  type        = string
}

variable "instance_class" {
  description = "RDS instance class"
  type        = string
}

variable "db_name" {
  description = "Name of the database to create"
  type        = string
}

variable "db_username" {
  description = "Master username for the database"
  type        = string
}

variable "db_password" {
  description = "Master password for the database"
  type        = string
  sensitive   = true
}

variable "db_port" {
  description = "Port for RDS database"
  type        = number
  default     = 3306
}

variable "allocated_storage" {
  description = "Allocated storage in GB for RDS"
  type        = number
  default     = 20
}

variable "multi_az" {
  description = "Enable Multi-AZ for RDS"
  type        = bool
  default     = false
}

variable "deletion_protection" {
  description = "Enable deletion protection for RDS"
  type        = bool
  default     = false
}

variable "account_name" {
  description = "AWS Account ID"
  type        = string
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot when deleting RDS"
  type        = bool
  default     = true
}

variable "backup_retention_period" {
  description = "Number of days to retain RDS backups"
  type        = number
  default     = 7
}

variable "http_port" {
  description = "HTTP port"
  type        = number
  default     = 80
}

variable "https_port" {
  description = "HTTPS port"
  type        = number
  default     = 443
}

variable "app_port" {
  description = "Application port for EC2 one"
  type        = number
  default     = 80
}

variable "ingress_cidr_blocks" {
  description = "CIDR blocks for ALB inbound"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "enable_ssh" {
  description = "Enable SSH on EC2 two"
  type        = bool
  default     = false
}

variable "ssh_cidr_blocks" {
  description = "CIDR blocks for SSH access"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

#--------------------------------
# cloudwatch
#--------------------------------
variable "alert_email" {
  description = "Email for CloudWatch alerts"
  type        = string
}

variable "cpu_threshold" {
  description = "CPU threshold percentage"
  type        = number
  default     = 80
}

variable "mem_threshold" {
  description = "Memory threshold percentage"
  type        = number
  default     = 80
}

variable "disk_threshold" {
  description = "Disk threshold percentage"
  type        = number
  default     = 80
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}