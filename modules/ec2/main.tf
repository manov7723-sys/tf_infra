# ──────────────────────────────────────────────
# EC2 Instance 1
# ──────────────────────────────────────────────
resource "aws_instance" "ec2_one" {
  ami                    = var.ec2_one_ami
  instance_type          = var.ec2_one_instance_type
  subnet_id              = var.ec2_one_subnet_id
  vpc_security_group_ids = var.ec2_one_security_group_ids
  key_name               = var.key_name
  iam_instance_profile   = var.iam_instance_profile_name   
  
  user_data = templatefile("${path.module}/userdata.sh", {
  ssm_parameter_name = var.ssm_parameter_name
  region             = var.region
})

  root_block_device {
    volume_size = var.ec2_one_volume_size
    volume_type = "gp3"
    encrypted   = true
    kms_key_id  = var.kms_key_arn
  }

  tags = merge(var.tags, {
    Name = "${var.name}-ec2-one"
  })
}

# ──────────────────────────────────────────────
# EC2 Instance 2
# ──────────────────────────────────────────────
resource "aws_instance" "ec2_two" {
  ami                    = var.ec2_two_ami
  instance_type          = var.ec2_two_instance_type
  subnet_id              = var.ec2_two_subnet_id
  vpc_security_group_ids = var.ec2_two_security_group_ids
  key_name               = var.key_name
  iam_instance_profile   = var.iam_instance_profile_name   

  root_block_device {
    volume_size = var.ec2_two_volume_size
    volume_type = "gp3"
    encrypted   = true
    kms_key_id  = var.kms_key_arn
  }

  tags = merge(var.tags, {
    Name = "${var.name}-ec2-two"
  })
}