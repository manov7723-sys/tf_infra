# ──────────────────────────────────────────────
# ALB Security Group
# ──────────────────────────────────────────────
resource "aws_security_group" "alb" {
  name        = "${var.name}-alb-sg"
  description = "Security group for ALB"
  vpc_id      = var.vpc_id
  tags = merge(var.tags, { Name = "${var.name}-alb-sg" })
}

resource "aws_security_group_rule" "alb_ingress_http" {
  type              = "ingress"
  from_port         = var.http_port
  to_port           = var.http_port
  protocol          = "tcp"
  cidr_blocks       = var.ingress_cidr_blocks
  security_group_id = aws_security_group.alb.id
  description       = "Allow HTTP from internet"
}

resource "aws_security_group_rule" "alb_ingress_https" {
  type              = "ingress"
  from_port         = var.https_port
  to_port           = var.https_port
  protocol          = "tcp"
  cidr_blocks       = var.ingress_cidr_blocks
  security_group_id = aws_security_group.alb.id
  description       = "Allow HTTPS from internet"
}

resource "aws_security_group_rule" "alb_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.alb.id
  description       = "Allow all outbound"
}

# ──────────────────────────────────────────────
# EC2 One Security Group
# ──────────────────────────────────────────────
resource "aws_security_group" "ec2_one" {
  name        = "${var.name}-ec2-one-sg"
  description = "Security group for EC2 instance 1"
  vpc_id      = var.vpc_id
  tags = merge(var.tags, { Name = "${var.name}-ec2-one-sg" })
}

resource "aws_security_group_rule" "ec2_one_ingress_from_alb" {
  type                     = "ingress"
  from_port                = var.app_port
  to_port                  = var.app_port
  protocol                 = "tcp"
  security_group_id        = aws_security_group.ec2_one.id
  source_security_group_id = aws_security_group.alb.id
  description              = "Allow traffic from ALB only"
}

resource "aws_security_group_rule" "ec2_one_egress_http" {
  type              = "egress"
  from_port         = var.http_port
  to_port           = var.http_port
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.ec2_one.id
  description       = "Allow HTTP outbound"
}


# ──────────────────────────────────────────────
# EC2 Two Security Group
# ──────────────────────────────────────────────
resource "aws_security_group" "ec2_two" {
  name        = "${var.name}-ec2-two-sg"
  description = "Security group for EC2 instance 2"
  vpc_id      = var.vpc_id
  tags = merge(var.tags, { Name = "${var.name}-ec2-two-sg" })
}

resource "aws_security_group_rule" "ec2_ingress_from_ec2_one" {
  type                     = "ingress"
  from_port                = var.db_port
  to_port                  = var.db_port
  protocol                 = "tcp"
  security_group_id        = aws_security_group.ec2_two.id
  source_security_group_id = aws_security_group.ec2_one.id
  description              = "Allow DB access from EC2 two only"
}

resource "aws_security_group_rule" "ec2_two_egress_http" {
  type              = "egress"
  from_port         = var.http_port
  to_port           = var.http_port
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.ec2_two.id
  description       = "Allow HTTP outbound"
}

resource "aws_security_group_rule" "ec2_two_egress_https" {
  type              = "egress"
  from_port         = var.https_port
  to_port           = var.https_port
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.ec2_two.id
  description       = "Allow HTTPS outbound"
}

resource "aws_security_group_rule" "ec2_two_egress_to_rds" {
  type                     = "egress"
  from_port                = var.db_port
  to_port                  = var.db_port
  protocol                 = "tcp"
  security_group_id        = aws_security_group.ec2_two.id
  source_security_group_id = aws_security_group.rds.id
  description              = "Allow DB port outbound to RDS"
}

# ──────────────────────────────────────────────
# RDS Security Group
# ──────────────────────────────────────────────
resource "aws_security_group" "rds" {
  name        = "${var.name}-rds-sg"
  description = "Security group for RDS"
  vpc_id      = var.vpc_id
  tags = merge(var.tags, { Name = "${var.name}-rds-sg" })
}

resource "aws_security_group_rule" "rds_ingress_from_ec2_two" {
  type                     = "ingress"
  from_port                = var.db_port
  to_port                  = var.db_port
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rds.id
  source_security_group_id = aws_security_group.ec2_two.id
  description              = "Allow DB access from EC2 two only"
}

resource "aws_security_group_rule" "rds_ingress_from_ec2_one" {
  type                     = "ingress"
  from_port                = var.db_port
  to_port                  = var.db_port
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rds.id
  source_security_group_id = aws_security_group.ec2_one.id
  description              = "Allow DB access from EC2 two only"
}

# ──────────────────────────────────────────────
# VPN Security Group
# ──────────────────────────────────────────────
resource "aws_security_group" "vpn" {
  name        = "${var.name}-vpn-sg"
  description = "Security group for Client VPN endpoint"
  vpc_id      = var.vpc_id
  tags        = merge(var.tags, { Name = "${var.name}-vpn-sg" })
}

resource "aws_security_group_rule" "vpn_ingress_udp" {
  type              = "ingress"
  from_port         = var.vpn_port
  to_port           = var.vpn_port
  protocol          = "udp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.vpn.id
  description       = "Allow VPN UDP"
}

resource "aws_security_group_rule" "vpn_ingress_tcp" {
  type              = "ingress"
  from_port         = var.vpn_port
  to_port           = var.vpn_port
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.vpn.id
  description       = "Allow VPN TCP"
}

resource "aws_security_group_rule" "vpn_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.vpn.id
  description       = "Allow all outbound"
}