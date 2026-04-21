terraform {
  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "~> 4.0"
    }

    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# ---------------------------
# Vault Provider
# ---------------------------
provider "vault" {
  address = "http://127.0.0.1:8200"
  # token is NOT hardcoded here
  # it will come from environment variable VAULT_TOKEN
}

# ---------------------------
# AWS Provider
# ---------------------------
provider "aws" {
  region = "us-east-1"

  # If you are using IAM user (temporary for now)
  # better is OIDC in real DevOps setup
}