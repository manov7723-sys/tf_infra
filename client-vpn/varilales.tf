variable "region" {
  type    = string
  default = "us-east-1"
}

variable "name" {
  type    = string
  default = "client-vpn"
}

variable "account_name" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.11.0/24", "10.0.12.0/24", "10.0.13.0/24"]
}

variable "availability_zones" {
  type    = list(string)
  default = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "enable_nat_gateway" {
  type    = bool
  default = true
}

variable "vpn_name" {
  type    = string
  default = "my-client-vpn"
}

variable "client_cidr" {
  type    = string
  default = "19.0.0.0/16"
}

variable "transport_protocol" {
  type    = string
  default = "udp"
}

variable "vpn_port" {
  type    = number
  default = 443
}

variable "split_tunnel" {
  type    = bool
  default = false
}

variable "dns_servers" {
  type    = list(string)
  default = ["8.8.8.8", "8.8.4.4"]
}