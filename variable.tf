variable "region" {
  default = "us-east-1"
}

variable "cidr_block" {
  default = "10.0.0.0/16"
}

variable "subnet_cidr_block_0" {
  default = "10.0.0.0/24"
}

variable "subnet_cidr_block_1" {
  default = "10.0.1.0/24"
}

variable "availability_zone_1a" {
  default = "us-east-1a"
}

variable "availability_zone_1b" {
  default = "us-east-1b"
}

variable "internet" {
  default = "0.0.0.0/0"
}

variable "ami_id_ubuntu_24_04" {
  default = "ami-0ecb62995f68bb549"
}

variable "instance_type_t3_micro" {
  default = "t3.micro"
}

variable "key_par_aws_prod" {
  default = "rama-sobha-n-viriginia"
}

variable "load_balancer_type_app" {
  default = "application"
}

variable "load_balancer_type_network" {
  default = "network"
}