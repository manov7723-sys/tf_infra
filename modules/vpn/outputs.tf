output "vpn_endpoint_id" {
  description = "Client VPN endpoint ID"
  value       = aws_ec2_client_vpn_endpoint.this.id
}

output "vpn_endpoint_dns" {
  description = "Client VPN endpoint DNS name"
  value       = aws_ec2_client_vpn_endpoint.this.dns_name
}

output "vpn_endpoint_arn" {
  description = "Client VPN endpoint ARN"
  value       = aws_ec2_client_vpn_endpoint.this.arn
}