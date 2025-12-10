resource "aws_security_group" "kilbha_sg" {
  name   = "kilbha_sg"
  vpc_id = aws_vpc.kilbha_vpc.id
  tags = {
    Name = "kilbha_sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "AllowSSH" {
  security_group_id = aws_security_group.kilbha_sg.id
  cidr_ipv4         = var.internet
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"

  tags = {
    Name = "AllowSSH"
  }
}

resource "aws_vpc_security_group_ingress_rule" "AllowHTTP" {
  security_group_id = aws_security_group.kilbha_sg.id
  cidr_ipv4         = var.internet
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"

  tags = {
    Name = "AllowHTTP"
  }
}

resource "aws_vpc_security_group_egress_rule" "AllowOutbound" {
  security_group_id = aws_security_group.kilbha_sg.id
  cidr_ipv4         = var.internet
  ip_protocol       = "-1"

  tags = {
    Name = "AllowOutbound"
  }
}