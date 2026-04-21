data "vault_kv_secret_v2" "vpn" {
  mount = "secret"
  name  = "vpn"
}

resource "aws_acm_certificate" "vpn_server" {
  private_key       = data.vault_kv_secret_v2.vpn.data["server_key"]
  certificate_body  = data.vault_kv_secret_v2.vpn.data["server_cert"]
  certificate_chain = data.vault_kv_secret_v2.vpn.data["ca_cert"]
}

# ✅ Client cert — ADD THIS
resource "aws_acm_certificate" "vpn_client" {
  private_key       = data.vault_kv_secret_v2.vpn.data["client_key"]
  certificate_body  = data.vault_kv_secret_v2.vpn.data["client_cert"]
  certificate_chain = data.vault_kv_secret_v2.vpn.data["ca_cert"]
}