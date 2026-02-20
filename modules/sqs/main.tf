resource "aws_sqs_queue" "dlq" {
  name = "${var.queue_name}-dlq"

  kms_master_key_id = "alias/aws/sqs"

  message_retention_seconds = 1209600
}

resource "aws_sqs_queue" "this" {
  name = var.queue_name

  kms_master_key_id = "alias/aws/sqs"

  visibility_timeout_seconds = 30
  message_retention_seconds  = 345600
  receive_wait_time_seconds  = 20

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dlq.arn
    maxReceiveCount     = 5
  })
}