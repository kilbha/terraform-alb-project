resource "aws_vpc" "kilbha_vpc" {
  cidr_block = var.cidr_block

  tags = {
    Name = "kilbha_vpc"
  }
}

resource "aws_subnet" "pub_subnet1" {
  vpc_id                  = aws_vpc.kilbha_vpc.id
  cidr_block              = var.subnet_cidr_block_0
  availability_zone       = var.availability_zone_1a
  map_public_ip_on_launch = true

  tags = {
    Name = "kilbha_subnet1"
  }
}

resource "aws_subnet" "pub_subnet2" {
  vpc_id                  = aws_vpc.kilbha_vpc.id
  cidr_block              = var.subnet_cidr_block_1
  availability_zone       = var.availability_zone_1b
  map_public_ip_on_launch = true

  tags = {
    Name = "kilbha_subnet2"
  }
}

resource "aws_internet_gateway" "kilbha_ig" {
  vpc_id = aws_vpc.kilbha_vpc.id

  tags = {
    Name = "kilbha_ig"
  }
}

resource "aws_route_table" "kilbha_rt" {
  vpc_id = aws_vpc.kilbha_vpc.id

  route {
    cidr_block = var.internet
    gateway_id = aws_internet_gateway.kilbha_ig.id
  }

  tags = {
    Name = "kilbha_rt"
  }
}

resource "aws_route_table_association" "kilbha_rta1" {
  route_table_id = aws_route_table.kilbha_rt.id
  subnet_id      = aws_subnet.pub_subnet1.id
}

resource "aws_route_table_association" "kilbha_rta2" {
  route_table_id = aws_route_table.kilbha_rt.id
  subnet_id      = aws_subnet.pub_subnet2.id
}