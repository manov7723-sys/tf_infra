variable "name" {
  description = "Name prefix"
  type        = string
}

variable "ec2_one_id" {
  description = "EC2 One instance ID"
  type        = string
}

variable "ec2_two_id" {
  description = "EC2 One instance ID"
  type        = string
}

variable "cpu_threshold" {
  description = "CPU utilization threshold percentage"
  type        = number
  default     = 80
}

variable "mem_threshold" {
  description = "Memory utilization threshold percentage"
  type        = number
  default     = 80
}

variable "disk_threshold" {
  description = "Disk usage threshold percentage"
  type        = number
  default     = 80
}

variable "alert_email" {
  description = "Email address for CloudWatch alerts"
  type        = string
}

variable "tags" {
  description = "Tags"
  type        = map(string)
  default     = {}
}

