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
  default = "us-east-1a"
}

variable "internet" {
  default = "0.0.0.0/0"
}