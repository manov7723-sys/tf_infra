variable "vpn_name" {
  description = "Name of the Client VPN"
  type        = string
}

variable "client_cidr" {
  description = "CIDR block for VPN clients (must not overlap with VPC CIDR)"
  type        = string
}

variable "transport_protocol" {
  description = "VPN transport protocol (tcp or udp)"
  type        = string
}

variable "vpn_port" {
  description = "Port used by VPN"
  type        = number
}

variable "split_tunnel" {
  description = "Enable split tunnel"
  type        = bool
}

variable "dns_servers" {
  description = "DNS servers for VPN clients"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID where VPN will be attached"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security group IDs for VPN"
  type        = list(string)
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs to associate with VPN"
  type        = list(string)
}