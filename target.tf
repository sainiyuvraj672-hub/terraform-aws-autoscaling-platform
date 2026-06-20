resource "aws_lb_target_group" "tg_alb" {

  name = "tg-alb"

  port     = 80
  protocol = "HTTP"

  target_type = "instance"

  vpc_id = data.aws_vpc.default.id


  health_check {

    enabled = true

    protocol = "HTTP"

    path = "/"

    matcher = "200"

    interval = 30

    timeout = 10

    healthy_threshold = 2

    unhealthy_threshold = 2

  }

}
