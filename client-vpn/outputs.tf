output "vpc_id" {
  value = module.vpc.vpc_id
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "vpn_endpoint_id" {
  value = module.client_vpn.vpn_endpoint_id
}

output "vpn_endpoint_dns" {
  value = module.client_vpn.vpn_endpoint_dns
}