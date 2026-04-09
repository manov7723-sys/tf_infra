# ──────────────────────────────────────────────
# Application Load Balancer
# ──────────────────────────────────────────────
resource "aws_lb" "this" {
  name               = "${var.name}-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.alb_sg_id]
  subnets            = var.public_subnet_ids

  enable_deletion_protection = var.enable_deletion_protection

  access_logs {
    bucket  = aws_s3_bucket.alb_access_logs.bucket
    prefix  = "alb"
    enabled = true
  }

  depends_on = [aws_s3_bucket_policy.alb_access_logs]

  tags = merge(var.tags, {
    Name = "${var.name}-alb"
  })
}

# ──────────────────────────────────────────────
# Target Group
# ──────────────────────────────────────────────
resource "aws_lb_target_group" "this" {
  name     = "${var.name}-tg"
  port     = var.target_port
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    enabled             = true
    path                = var.health_check_path
    port                = "traffic-port"
    protocol            = "HTTP"
    healthy_threshold   = var.healthy_threshold
    unhealthy_threshold = var.unhealthy_threshold
    timeout             = var.health_check_timeout
    interval            = var.health_check_interval
    matcher             = "200"
  }

  tags = merge(var.tags, {
    Name = "${var.name}-tg"
  })
}

# ──────────────────────────────────────────────
# Target Group Attachment — EC2 One
# ──────────────────────────────────────────────
resource "aws_lb_target_group_attachment" "ec2_one" {
  target_group_arn = aws_lb_target_group.this.arn
  target_id        = var.ec2_one_id
  port             = var.target_port
}

# ──────────────────────────────────────────────
# Listener — HTTP
# ──────────────────────────────────────────────
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.this.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.this.arn
  }

  tags = merge(var.tags, {
    Name = "${var.name}-http-listener"
  })
}


# ── ALB Access Log S3 Bucket ─────────────────────
resource "aws_s3_bucket" "alb_access_logs" {
  bucket        = "${var.name}-alb-access-logs-${var.account_name}"
  force_destroy = true
  tags          = merge(var.tags, { Name = "${var.name}-alb-access-logs" })
}

resource "aws_s3_bucket_public_access_block" "alb_access_logs" {
  bucket                  = aws_s3_bucket.alb_access_logs.id
  block_public_acls       = true
  block_public_policy     = false
  ignore_public_acls      = true
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "alb_access_logs" {
  bucket = aws_s3_bucket.alb_access_logs.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "ALBAccessLogDelivery"
      Effect    = "Allow"
      Principal = { AWS = "arn:aws:iam::127311923021:root" }
      Action    = "s3:PutObject"
      Resource  = "${aws_s3_bucket.alb_access_logs.arn}/alb/AWSLogs/${var.account_name}/*"
    },
    {
      Sid       = "AWSLogDeliveryAclCheck"   
      Effect    = "Allow"
      Principal = { Service = "elasticloadbalancing.amazonaws.com" }
      Action    = "s3:GetBucketAcl"
      Resource  = aws_s3_bucket.alb_access_logs.arn
    }]
  })
}