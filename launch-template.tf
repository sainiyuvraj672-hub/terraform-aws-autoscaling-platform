resource "aws_launch_template" "lt_nginx" {

  name = "lt-nginx"

  image_id      = var.image_id
  instance_type = "t2.micro"

  key_name = var.key_name

  network_interfaces {
    associate_public_ip_address = true

    security_groups = [
      aws_security_group.ec2_asg_sg.id
    ]
  }

  user_data = base64encode(
    file("${path.module}/script.sh")
  )

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "asg-nginx"
    }
  }

}
