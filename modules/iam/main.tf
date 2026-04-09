# ──────────────────────────────────────────────
# IAM Role
# ──────────────────────────────────────────────
resource "aws_iam_role" "this" {
  name        = "${var.name}-role"
  description = var.role_description

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = var.trusted_services
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = merge(var.tags, {
    Name = "${var.name}-role"
  })
}

# ──────────────────────────────────────────────
# IAM Instance Profile
# ──────────────────────────────────────────────
resource "aws_iam_instance_profile" "this" {
  count = var.create_instance_profile ? 1 : 0

  name = "${var.name}-instance-profile"
  role = aws_iam_role.this.name

  tags = merge(var.tags, {
    Name = "${var.name}-instance-profile"
  })
}

# ──────────────────────────────────────────────
# Attach AWS Managed Policies
# ──────────────────────────────────────────────
resource "aws_iam_role_policy_attachment" "managed" {
  for_each = toset(var.managed_policy_arns)

  role       = aws_iam_role.this.name
  policy_arn = each.value
}
