module "events_queue" {
  source = "./modules/sqs"

  queue_name = "events-queue"
}

resource "aws_sns_topic" "payment_alerts" {
  name = "PaymentQueueAlerts"
}
 
resource "aws_sns_topic_subscription" "email_sub" {
  topic_arn = aws_sns_topic.payment_alerts.arn
  protocol  = "email"
  endpoint  = "roopasahithi04@gmail.com" # replace with your email
}
 
# CloudWatch Alarm - Queue Depth
resource "aws_cloudwatch_metric_alarm" "sqs_queue_depth" {
  alarm_name          = "PaymentQueueHighDepth"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "ApproximateNumberOfMessagesVisible"
  namespace           = "AWS/SQS"
  period              = 60
  statistic           = "Average"
  threshold           = 90
  alarm_description   = "Alert when payment queue depth is high"
  dimensions = {
    QueueName = module.events_queue.queue_name
  }
  alarm_actions = [
    aws_sns_topic.payment_alerts.arn,
    aws_lambda_function.auto_process.arn
  ]
}
 
