resource "aws_lb" "kilbha_alb" {
  name               = "kilbha-alb"
  internal           = false
  load_balancer_type = var.load_balancer_type_app
  security_groups    = [aws_security_group.kilbha_sg.id]
  subnets            = [aws_subnet.pub_subnet1.id, aws_subnet.pub_subnet2.id]

  tags = {
    Name = "kilbha_alb"
  }
}

resource "aws_lb_target_group" "kilbha_tg" {
  name     = "kilbha-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.kilbha_vpc.id

  health_check {
    path = "/"
    port = "traffic-port"
  }

  tags = {
    Name = "kilbha_tg"
  }
}

resource "aws_lb_target_group_attachment" "kilbha_tga1" {
  target_group_arn = aws_lb_target_group.kilbha_tg.arn
  target_id        = aws_instance.kilbha_instance1.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "kilbha_tga2" {
  target_group_arn = aws_lb_target_group.kilbha_tg.arn
  target_id        = aws_instance.kilbha_instance2.id
  port             = 80
}

resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.kilbha_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    target_group_arn = aws_lb_target_group.kilbha_tg.arn
    type             = "forward"
  }
}