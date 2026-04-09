terraform {
  backend "s3" {
    bucket         = "my-project-terraform-state-945219712738"
    key            = "dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}


module "vpc" {
  source               = "../../modules/vpc"
  name                 = var.name
  cidr_block           = var.cidr_block
  public_subnet_cidrs  = var.public_subnets
  private_subnet_cidrs = var.private_subnets
  availability_zones   = var.azs
  account_name           = var.account_name  
  tags                 = var.tags
}                                            

module "kms" {
  source = "../../modules/kms"
  name   = var.name
  tags   = var.tags
}

module "sg" {
  source = "../../modules/sg"
  name   = var.name
  vpc_id = module.vpc.vpc_id
  tags   = var.tags

  http_port           = var.http_port
  https_port          = var.https_port
  app_port            = var.app_port
  db_port             = var.db_port
  ingress_cidr_blocks = var.ingress_cidr_blocks
  enable_ssh          = var.enable_ssh
  ssh_cidr_blocks     = var.ssh_cidr_blocks
}



module "iam" {
  source = "../../modules/iam"

  name                    = var.name
  trusted_services        = ["ec2.amazonaws.com"]
  create_instance_profile = true

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess",
    "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy",
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
    "arn:aws:iam::aws:policy/AmazonEC2FullAccess"
  ]

  tags = var.tags
}


module "ec2" {
  source                    = "../../modules/ec2"
  name                      = var.name
  key_name                  = var.key_name
  tags                      = var.tags
  kms_key_arn               = module.kms.key_arn
  iam_instance_profile_name = module.iam.instance_profile_name


  # EC2 One
  ec2_one_ami                = var.ec2_one_ami
  ec2_one_instance_type      = var.ec2_one_instance_type
  ec2_one_subnet_id          = module.vpc.private_subnet_ids[0]
  ec2_one_security_group_ids = [module.sg.ec2_one_sg_id]
  ec2_one_volume_size        = var.ec2_one_volume_size

  #Cloudwacth
  ssm_parameter_name = module.cloudwatch.ssm_parameter_name
  region             = var.region

  # EC2 Two
  ec2_two_ami                = var.ec2_two_ami
  ec2_two_instance_type      = var.ec2_two_instance_type
  ec2_two_subnet_id          = module.vpc.private_subnet_ids[1]
  ec2_two_security_group_ids = [module.sg.ec2_two_sg_id]
  ec2_two_volume_size        = var.ec2_two_volume_size
}

module "cloudwatch" {
  source      = "../../modules/cloudwatch"
  name        = var.name
  ec2_one_id  = module.ec2.ec2_one_id
  ec2_two_id  = module.ec2.ec2_two_id
  alert_email = var.alert_email

  cpu_threshold  = var.cpu_threshold
  mem_threshold  = var.mem_threshold
  disk_threshold = var.disk_threshold


  tags = var.tags
}

module "alb" {
  source = "../../modules/alb"

  name              = var.name
  vpc_id            = module.vpc.vpc_id
  alb_sg_id         = module.sg.alb_sg_id
  public_subnet_ids = module.vpc.public_subnet_ids
  ec2_one_id        = module.ec2.ec2_one_id
  account_name      = var.account_name
  tags              = var.tags

  # optional — override defaults if needed
  target_port                = var.target_port
  health_check_path          = var.health_check_path
  enable_deletion_protection = var.enable_deletion_protection
}

module "rds" {
  source = "../../modules/rds"

  name = var.name
  tags = var.tags

  # Network
  subnet_ids         = module.vpc.private_subnet_ids
  security_group_ids = [module.sg.rds_sg_id]

  # RDS Instance
  engine_version    = var.engine_version
  instance_class    = var.instance_class
  allocated_storage = var.allocated_storage
  db_port           = var.db_port

  # Credentials — correct names
  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password

  # Settings
  multi_az                = var.multi_az
  deletion_protection     = var.deletion_protection
  skip_final_snapshot     = var.skip_final_snapshot
  backup_retention_period = var.backup_retention_period
}
