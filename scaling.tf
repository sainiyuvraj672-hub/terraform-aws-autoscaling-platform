resource "aws_autoscaling_policy" "cpu_target_tracking" {

  name = "cpu-target-tracking"

  autoscaling_group_name = aws_autoscaling_group.asg_web.name

  policy_type = "TargetTrackingScaling"

  target_tracking_configuration {

    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = 50.0

    disable_scale_in = false
  }
}
