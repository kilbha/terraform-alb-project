resource "aws_instance" "kilbha_instance1" {

  ami                    = var.ami_id_ubuntu_24_04
  instance_type          = var.instance_type_t3_micro
  key_name               = var.key_par_aws_prod
  vpc_security_group_ids = [aws_security_group.kilbha_sg.id]
  subnet_id              = aws_subnet.pub_subnet1.id
  user_data              = base64encode(file("userdata1.sh"))

  tags = {
    Name = "kilbha_instance1"
  }
}

resource "aws_instance" "kilbha_instance2" {

  ami                    = var.ami_id_ubuntu_24_04
  instance_type          = var.instance_type_t3_micro
  key_name               = var.key_par_aws_prod
  vpc_security_group_ids = [aws_security_group.kilbha_sg.id]
  subnet_id              = aws_subnet.pub_subnet2.id
  user_data              = base64encode(file("userdata2.sh"))

  tags = {
    Name = "kilbha_instance2"
  }
}