module "vpc" {
  source = "../modules/vpc"

  name                 = var.name
  cidr_block           = var.cidr_block
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  enable_nat_gateway   = var.enable_nat_gateway
  account_name         = var.account_name
  tags                 = var.tags
}

module "sg" {
  source = "../modules/sg"

  name     = var.name
  vpc_id   = module.vpc.vpc_id
  vpn_port = var.vpn_port
  tags     = var.tags
}

module "client_vpn" {
  source = "../modules/vpn"

  vpn_name           = var.vpn_name
  client_cidr        = var.client_cidr
  transport_protocol = var.transport_protocol
  vpn_port           = var.vpn_port
  split_tunnel       = var.split_tunnel
  dns_servers        = var.dns_servers

  # from vpc module
  vpc_id             = module.vpc.vpc_id
  vpc_cidr           = module.vpc.vpc_cidr
  private_subnet_ids = slice(module.vpc.private_subnet_ids, 0, 2)
  public_subnet_ids  = slice(module.vpc.public_subnet_ids, 2, 3)

  # from sg module
  security_group_ids = [module.sg.vpn_sg_id]

  tags = var.tags
}