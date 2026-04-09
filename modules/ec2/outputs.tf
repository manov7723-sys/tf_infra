# ──────────────────────────────────────────────
# EC2 One Outputs
# ──────────────────────────────────────────────
output "ec2_one_id" {
  description = "Instance ID of EC2 instance 1"
  value       = aws_instance.ec2_one.id
}


output "ec2_one_private_ip" {
  description = "Private IP of EC2 instance 1"
  value       = aws_instance.ec2_one.private_ip
}

output "ec2_one_public_ip" {
  description = "Public IP of EC2 instance 1"
  value       = aws_instance.ec2_one.public_ip
}

# ──────────────────────────────────────────────
# EC2 Two Outputs
# ──────────────────────────────────────────────
output "ec2_two_id" {
  description = "Instance ID of EC2 instance 2"
  value       = aws_instance.ec2_two.id
}

output "ec2_two_private_ip" {
  description = "Private IP of EC2 instance 2"
  value       = aws_instance.ec2_two.private_ip
}

output "ec2_two_public_ip" {
  description = "Public IP of EC2 instance 2"
  value       = aws_instance.ec2_two.public_ip
}

