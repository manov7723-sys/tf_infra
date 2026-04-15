variable "vpc_id" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "vpn_name" {
  type    = string
  default = "my-client-vpn"
}

variable "client_cidr" {
  type    = string
  default = "19.0.0.0/16"
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "security_group_ids" {
  type = list(string)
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

variable "tags" {
  type    = map(string)
  default = {}
}