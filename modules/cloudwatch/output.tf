output "ssm_parameter_name" {
  description = "SSM parameter name for CloudWatch agent config"
  value       = aws_ssm_parameter.cloudwatch_config.name
}

output "sns_topic_arn" {
  description = "SNS topic ARN for alerts"
  value       = aws_sns_topic.alerts.arn
}