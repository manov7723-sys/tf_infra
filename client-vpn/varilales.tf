# ── General ───────────────────────────────────────────────────────────────

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Name prefix for all resources"
  type        = string
}

variable "account_name" {
  description = "AWS account name"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}

# ── VPC ───────────────────────────────────────────────────────────────────

variable "cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "List of public subnet CIDRs"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "private_subnet_cidrs" {
  description = "List of private subnet CIDRs"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24", "10.0.13.0/24"]
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "enable_nat_gateway" {
  description = "Enable NAT gateway"
  type        = bool
  default     = true
}

# ── SG ────────────────────────────────────────────────────────────────────

variable "vpn_port" {
  description = "VPN port for security group rules"
  type        = number
  default     = 443
}

# ── VPN ───────────────────────────────────────────────────────────────────

variable "vpn_name" {
  description = "Name of the Client VPN endpoint"
  type        = string
  default     = "my-client-vpn"
}

variable "client_cidr" {
  description = "CIDR block for VPN clients"
  type        = string
  default     = "19.0.0.0/16"
}

variable "transport_protocol" {
  description = "UDP or TCP"
  type        = string
  default     = "udp"
}

variable "split_tunnel" {
  description = "false = full tunnel, true = split tunnel"
  type        = bool
  default     = false
}

variable "dns_servers" {
  description = "DNS servers for VPN clients"
  type        = list(string)
  default     = ["8.8.8.8", "8.8.4.4"]
}