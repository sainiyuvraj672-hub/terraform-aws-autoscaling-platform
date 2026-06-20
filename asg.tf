resource "aws_autoscaling_group" "asg_web" {
  name             = "asg-web"
  min_size         = 1
  desired_capacity = 1
  max_size         = 5


  vpc_zone_identifier = data.aws_subnets.default.ids

  target_group_arns = [
    aws_lb_target_group.tg_alb.arn
  ]
  launch_template {

    id      = aws_launch_template.lt_nginx.id
    version = "$Latest"

  }

  health_check_type         = "ELB"
  health_check_grace_period = 180

}
