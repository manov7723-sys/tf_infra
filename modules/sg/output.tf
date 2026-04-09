output "alb_sg_id" {
  value = aws_security_group.alb.id
}

output "ec2_one_sg_id" {
  value = aws_security_group.ec2_one.id
}

output "ec2_two_sg_id" {
  value = aws_security_group.ec2_two.id
}

output "rds_sg_id" {
  value = aws_security_group.rds.id
}