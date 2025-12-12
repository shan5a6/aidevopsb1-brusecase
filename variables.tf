variable "region" {
  default = "us-east-1"
}

variable "environment" {
  default = "dev"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  default = "10.0.2.0/24"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "key_name" {
  default = "your-key-name"
}

variable "project" {
  default = "dvs-aidevops-b1"
}

variable "costcode" {
  default = "CC001"
}

variable "owner" {
  default = "DevOps Team"
}