variable "topic_name" {
  description = "SNS topic name"
}

variable "email_subscriptions" {
  description = "Email addresses to subscribe to SNS"
  type        = list(string)
}
