# ──────────────────────────────────────────────
# Common
# ──────────────────────────────────────────────
variable "name" {
  description = "Name prefix for all IAM resources"
  type        = string
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}

# ──────────────────────────────────────────────
# IAM Role
# ──────────────────────────────────────────────
variable "role_description" {
  description = "Description for the IAM role"
  type        = string
  default     = "IAM role managed by Terraform"
}

variable "trusted_services" {
  description = "AWS services that can assume this role"
  type        = list(string)
  default     = ["ec2.amazonaws.com"]
}

# ──────────────────────────────────────────────
# Instance Profile
# ──────────────────────────────────────────────
variable "create_instance_profile" {
  description = "Whether to create an EC2 instance profile"
  type        = bool
  default     = true
}

# ──────────────────────────────────────────────
# Managed Policies
# ──────────────────────────────────────────────
variable "managed_policy_arns" {
  description = "List of AWS managed policy ARNs to attach to the role"
  type        = list(string)
  default     = []
}