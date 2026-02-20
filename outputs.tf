output "queue_url" {
  value = module.events_queue.queue_url
}

output "queue_arn" {
  value = module.events_queue.queue_arn
}

output "dlq_arn" {
  value = module.events_queue.dlq_arn
}

output "payment_alerts_sns_arn" {
  value = aws_sns_topic.payment_alerts.arn
}
 
output "sqs_queue_depth_alarm_arn" {
  value = aws_cloudwatch_metric_alarm.sqs_queue_depth.arn
}
 
output "sqs_oldest_message_alarm_arn" {
  value = aws_cloudwatch_metric_alarm.sqs_oldest_message.arn
}
 
output "auto_process_lambda_arn" {
  value = aws_lambda_function.auto_process.arn
}