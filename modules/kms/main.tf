resource "aws_kms_key" "this" {
  description             = var.description
  deletion_window_in_days = var.deletion_window_in_days
  enable_key_rotation     = var.enable_key_rotation
  multi_region            = var.multi_region

  tags = merge(var.tags, {
    Name = "${var.name}-kms-key"
  })
}

resource "aws_kms_alias" "this" {
  name          = "alias/${var.name}-kms-key"
  target_key_id = aws_kms_key.this.key_id
}