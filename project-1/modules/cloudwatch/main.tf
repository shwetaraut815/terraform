resource "aws_cloudwatch_metric_alarm" "alarm" {
    alarm_name = "high cpu"
    comparison_operator = "GreaterThanThreshold"
    evaluation_periods = 1
    metric_name  = "CPUUtilization"
    namespace = "AWS/EC2"
    period = 60
    statistic = "Average" 
    threshold = 70

    dimensions = {
      InstanceID = aws_instance.dev.id

    }

    alarm_description = "alarm when cpu exceeds 70%"
    alarm_actions = [aws_sns_topic.alert.arn]


}


