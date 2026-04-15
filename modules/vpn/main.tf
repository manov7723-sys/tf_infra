# ── Upload certs to ACM ───────────────────────────────────────────────────

resource "aws_acm_certificate" "server" {
  private_key       = file("${path.root}/certs/server.key")
  certificate_body  = file("${path.root}/certs/server.crt")
  certificate_chain = file("${path.root}/certs/ca.crt")

  tags = merge(var.tags, {
    Name = "${var.vpn_name}-server-cert"
  })
}

resource "aws_acm_certificate" "client" {
  private_key       = file("${path.root}/certs/client.key")
  certificate_body  = file("${path.root}/certs/client.crt")
  certificate_chain = file("${path.root}/certs/ca.crt")

    tags = merge(var.tags, {
    Name = "${var.vpn_name}-client-cert"
  })
}

# ── Client VPN Endpoint ───────────────────────────────────────────────────

resource "aws_ec2_client_vpn_endpoint" "this" {
  description        = var.vpn_name
  server_certificate_arn = aws_acm_certificate.server.arn  # ✅ from acm resource
  client_cidr_block  = var.client_cidr
  transport_protocol = var.transport_protocol
  vpn_port           = var.vpn_port
  split_tunnel       = var.split_tunnel
  vpc_id             = var.vpc_id
  security_group_ids = var.security_group_ids

  authentication_options {
    type                       = "certificate-authentication"
    root_certificate_chain_arn = aws_acm_certificate.client.arn 
  }

  connection_log_options {
    enabled = false
  }

  dns_servers = var.dns_servers

  tags = merge(var.tags, {
    Name = var.vpn_name
  })
}

# ── Associate 3 Private Subnets ───────────────────────────────────────────

resource "aws_ec2_client_vpn_network_association" "subnet_1" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  subnet_id              = var.private_subnet_ids[0]
}

resource "aws_ec2_client_vpn_network_association" "subnet_2" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  subnet_id              = var.private_subnet_ids[1]
}

resource "aws_ec2_client_vpn_network_association" "subnet_3" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  subnet_id              = var.public_subnet_ids[2]
}

# ── Authorization Rules ───────────────────────────────────────────────────

resource "aws_ec2_client_vpn_authorization_rule" "vpc_access" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  target_network_cidr    = var.vpc_cidr
  authorize_all_groups   = true
}

resource "aws_ec2_client_vpn_authorization_rule" "internet_access" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  target_network_cidr    = "0.0.0.0/0"
  authorize_all_groups   = true
}

# ── Routes ────────────────────────────────────────────────────────────────

resource "aws_ec2_client_vpn_route" "vpc_subnet_1" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  destination_cidr_block = var.vpc_cidr
  target_vpc_subnet_id   = var.private_subnet_ids[0]
  depends_on             = [aws_ec2_client_vpn_network_association.subnet_1]
}

resource "aws_ec2_client_vpn_route" "vpc_subnet_2" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  destination_cidr_block = var.vpc_cidr
  target_vpc_subnet_id   = var.private_subnet_ids[1]
  depends_on             = [aws_ec2_client_vpn_network_association.subnet_2]
}

resource "aws_ec2_client_vpn_route" "vpc_subnet_3" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  destination_cidr_block = var.vpc_cidr
  target_vpc_subnet_id   = var.public_subnet_ids[2]
  depends_on             = [aws_ec2_client_vpn_network_association.subnet_3]
}

resource "aws_ec2_client_vpn_route" "internet_subnet_1" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  destination_cidr_block = "0.0.0.0/0"
  target_vpc_subnet_id   = var.private_subnet_ids[0]
  depends_on             = [aws_ec2_client_vpn_network_association.subnet_1]
}

resource "aws_ec2_client_vpn_route" "internet_subnet_2" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  destination_cidr_block = "0.0.0.0/0"
  target_vpc_subnet_id   = var.private_subnet_ids[1]
  depends_on             = [aws_ec2_client_vpn_network_association.subnet_2]
}

resource "aws_ec2_client_vpn_route" "internet_subnet_3" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  destination_cidr_block = "0.0.0.0/0"
  target_vpc_subnet_id   = var.public_subnet_ids[2]
  depends_on             = [aws_ec2_client_vpn_network_association.subnet_3]
}