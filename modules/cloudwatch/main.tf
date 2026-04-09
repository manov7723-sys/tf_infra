# ──────────────────────────────────────────────
# SSM Parameter — CloudWatch Agent Config
# ──────────────────────────────────────────────
resource "aws_ssm_parameter" "cloudwatch_config" {
  name  = "/${var.name}/cloudwatch-agent-config"
  type  = "String"
  value = jsonencode({
    agent = {
      metrics_collection_interval = 60
      run_as_user                 = "root"
    }
    metrics = {
      namespace = "${var.name}/EC2Metrics"
      append_dimensions = {
        InstanceId = "$${aws:InstanceId}"
      }
      metrics_collected = {
        mem = {
          measurement                 = ["mem_used_percent"]
          metrics_collection_interval = 60
        }
        disk = {
          measurement                 = ["disk_used_percent"]
          metrics_collection_interval = 60
          resources                   = ["/"]
        }
      }
    }
  })
  tags = var.tags
}

# ──────────────────────────────────────────────
# SNS Topic for Alerts
# ──────────────────────────────────────────────
resource "aws_sns_topic" "alerts" {
  name = "${var.name}-cloudwatch-alerts"
  tags = var.tags
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

# ──────────────────────────────────────────────
# Locals — EC2 Instances
# ──────────────────────────────────────────────
locals {
  instances = {
    ec2-one = var.ec2_one_id
    ec2-two = var.ec2_two_id
  }
}

# ──────────────────────────────────────────────
# CPU Alarm — built-in AWS metric
# ──────────────────────────────────────────────
resource "aws_cloudwatch_metric_alarm" "cpu_high" {
  for_each            = local.instances
  alarm_name          = "${var.name}-${each.key}-cpu-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 60
  statistic           = "Average"
  threshold           = var.cpu_threshold
  alarm_description   = "CPU utilization is too high"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    InstanceId = each.value
  }

  tags = var.tags
}

# ──────────────────────────────────────────────
# Memory Alarm — agent metric
# ──────────────────────────────────────────────
resource "aws_cloudwatch_metric_alarm" "mem_high" {
  for_each            = local.instances
  alarm_name          = "${var.name}-${each.key}-mem-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "mem_used_percent"
  namespace           = "${var.name}/EC2Metrics"
  period              = 60
  statistic           = "Average"
  threshold           = var.mem_threshold
  alarm_description   = "Memory utilization is too high"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    InstanceId = each.value
  }

  tags = var.tags
}

# ──────────────────────────────────────────────
# Disk Alarm — agent metric
# ──────────────────────────────────────────────
resource "aws_cloudwatch_metric_alarm" "disk_high" {
  for_each            = local.instances
  alarm_name          = "${var.name}-${each.key}-disk-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "disk_used_percent"
  namespace           = "${var.name}/EC2Metrics"
  period              = 60
  statistic           = "Average"
  threshold           = var.disk_threshold
  alarm_description   = "Disk usage is too high"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    InstanceId = each.value
    path       = "/"
    device     = "xvda1"
    fstype     = "ext4"
  }

  tags = var.tags
}

# ──────────────────────────────────────────────
# Status Check Failed — built-in AWS metric
# ──────────────────────────────────────────────
resource "aws_cloudwatch_metric_alarm" "status_check_failed" {
  for_each            = local.instances
  alarm_name          = "${var.name}-${each.key}-status-check-failed"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "StatusCheckFailed"
  namespace           = "AWS/EC2"
  period              = 60
  statistic           = "Maximum"
  threshold           = 0
  alarm_description   = "EC2 status check failed"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  ok_actions          = [aws_sns_topic.alerts.arn]

  dimensions = {
    InstanceId = each.value
  }

  tags = var.tags
}