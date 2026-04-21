# ── Get certs from Vault ───────────────────────────────────────────────

data "vault_kv_secret_v2" "vpn" {
  mount = "secret"
  name  = "vpn"
}

# ── Upload SERVER cert to ACM ──────────────────────────────────────────

resource "aws_acm_certificate" "server" {
  private_key       = data.vault_kv_secret_v2.vpn.data["server_key"]
  certificate_body  = data.vault_kv_secret_v2.vpn.data["server_cert"]
  certificate_chain = data.vault_kv_secret_v2.vpn.data["ca_cert"]

  tags = merge(var.tags, {
    Name = "${var.vpn_name}-server-cert"
  })
}

# ── Upload CLIENT cert to ACM ──────────────────────────────────────────

resource "aws_acm_certificate" "client" {
  private_key       = data.vault_kv_secret_v2.vpn.data["client_key"]
  certificate_body  = data.vault_kv_secret_v2.vpn.data["client_cert"]
  certificate_chain = data.vault_kv_secret_v2.vpn.data["ca_cert"]

  tags = merge(var.tags, {
    Name = "${var.vpn_name}-client-cert"
  })
}

# ── Client VPN Endpoint ───────────────────────────────────────────────

resource "aws_ec2_client_vpn_endpoint" "this" {
  description            = var.vpn_name
  server_certificate_arn = aws_acm_certificate.server.arn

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

# ── Locals ─────────────────────────────────────────────────────────────

locals {
  private_subnet_map = { for idx, id in var.private_subnet_ids : "private-${idx}" => id }
  public_subnet_map  = { for idx, id in var.public_subnet_ids : "public-${idx}" => id }
  all_subnet_map     = merge(local.private_subnet_map, local.public_subnet_map)  # ✅ Combined for routes
}

# ── Subnet Associations ────────────────────────────────────────────────

resource "aws_ec2_client_vpn_network_association" "private" {
  for_each = local.private_subnet_map  # ✅ Private subnets (0 and 1)

  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  subnet_id              = each.value
}

resource "aws_ec2_client_vpn_network_association" "public" {
  for_each = local.public_subnet_map   # ✅ Public subnet (2)

  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  subnet_id              = each.value
}

# ── Authorization Rules ───────────────────────────────────────────────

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

# ── Routes ────────────────────────────────────────────────────────────

resource "aws_ec2_client_vpn_route" "vpc_routes" {
  for_each = local.all_subnet_map   # ✅ All subnets

  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  destination_cidr_block = var.vpc_cidr
  target_vpc_subnet_id   = each.value

  depends_on = [
    aws_ec2_client_vpn_network_association.private,
    aws_ec2_client_vpn_network_association.public
  ]
}

resource "aws_ec2_client_vpn_route" "internet_routes" {
  for_each = local.all_subnet_map   # ✅ All subnets

  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.this.id
  destination_cidr_block = "0.0.0.0/0"
  target_vpc_subnet_id   = each.value

  depends_on = [
    aws_ec2_client_vpn_network_association.private,
    aws_ec2_client_vpn_network_association.public
  ]
}