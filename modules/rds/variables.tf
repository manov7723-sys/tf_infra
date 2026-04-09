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
  default     = {}
}

# ──────────────────────────────────────────────
# Network
# ──────────────────────────────────────────────
variable "subnet_ids" {
  description = "List of subnet IDs for RDS subnet group"
  type        = list(string)
}

variable "security_group_ids" {
  description = "List of security group IDs for RDS"
  type        = list(string)
  default     = []
}

# ──────────────────────────────────────────────
# RDS Instance
# ──────────────────────────────────────────────
variable "engine_version" {
  description = "MySQL engine version"
  type        = string
  default     = "8.0"
}

variable "instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Allocated storage in GB"
  type        = number
  default     = 20
}

variable "db_port" {
  description = "MySQL port"
  type        = number
  default     = 3306
}

# ──────────────────────────────────────────────
# Database Credentials
# ──────────────────────────────────────────────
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
  sensitive   = true   # ✅ hides value in terraform plan/apply output
}

# ──────────────────────────────────────────────
# RDS Settings
# ──────────────────────────────────────────────
variable "multi_az" {
  description = "Enable Multi-AZ for high availability"
  type        = bool
  default     = false
}

variable "deletion_protection" {
  description = "Enable deletion protection"
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot when deleting RDS"
  type        = bool
  default     = true
}

variable "backup_retention_period" {
  description = "Number of days to retain backups"
  type        = number
  default     = 7
}