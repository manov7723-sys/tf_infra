# ──────────────────────────────────────────────
# Common
# ──────────────────────────────────────────────
variable "name" {
  description = "Name prefix for all resources"
  type        = string
}

variable "key_name" {
  description = "EC2 Key pair name for SSH access"
  type        = string
}

variable "kms_key_arn" {
  description = "KMS key ARN for EC2 volume encryption"
  type        = string
}

variable "ssm_parameter_name" {
  description = "SSM parameter name for CloudWatch agent config"
  type        = string
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}

# ──────────────────────────────────────────────
# EC2 One
# ──────────────────────────────────────────────
variable "ec2_one_ami" {
  description = "AMI ID for EC2 instance 1"
  type        = string
}

variable "ec2_one_instance_type" {
  description = "Instance type for EC2 instance 1"
  type        = string
  default     = "t2.micro"
}

variable "ec2_one_subnet_id" {
  description = "Subnet ID for EC2 instance 1"
  type        = string
}

variable "ec2_one_security_group_ids" {
  description = "Security group IDs for EC2 instance 1"
  type        = list(string)
  default     = []
}

variable "ec2_one_volume_size" {
  description = "Root volume size in GB for EC2 instance 1"
  type        = number
  default     = 20
}

# ──────────────────────────────────────────────
# EC2 Two
# ──────────────────────────────────────────────
variable "ec2_two_ami" {
  description = "AMI ID for EC2 instance 2"
  type        = string
}

variable "ec2_two_instance_type" {
  description = "Instance type for EC2 instance 2"
  type        = string
  default     = "t3.xlarge"
}

variable "ec2_two_subnet_id" {
  description = "Subnet ID for EC2 instance 2"
  type        = string
}

variable "ec2_two_security_group_ids" {
  description = "Security group IDs for EC2 instance 2"
  type        = list(string)
  default     = []
}

variable "ec2_two_volume_size" {
  description = "Root volume size in GB for EC2 instance 2"
  type        = number
  default     = 20
}

# ──────────────────────────────────────────────
# IAM                        ← ✅ newly added
# ──────────────────────────────────────────────
variable "iam_instance_profile_name" {
  description = "IAM instance profile name to attach to both EC2 instances"
  type        = string
  default     = null   # optional — EC2 works without a role too
}