provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc/1934b49"

  myvpc_name         = "dvs-aidevops-b1-vpc-dev"
  myvpc_cidr         = var.vpc_cidr
  myigw_name         = "dvs-aidevops-b1-igw-dev"
  myroute_name       = "dvs-aidevops-b1-route-dev"
  mypubsubnet_name   = "dvs-aidevops-b1-pubsubnet-dev"
  mypubsubnet_cidr   = var.public_subnet_cidr
  mysecgroup_name    = "dvs-aidevops-b1-secgroup-dev"

  tags = {
    Project = var.project
    Env     = var.environment
    Owner   = var.owner
  }
}

resource "aws_subnet" "private_subnet" {
  vpc_id     = module.vpc.myvpcid
  cidr_block = var.private_subnet_cidr
  availability_zone = "${var.region}b"

  tags = {
    Name    = "dvs-aidevops-b1-privsubnet-dev"
    Project = var.project
    Env     = var.environment
    Owner   = var.owner
  }
}

module "ec2" {
  source = "./modules/ec2/1934b49"

  myserver_name  = "dvs-aidevops-b1-ec2-dev"
  instance_type  = var.instance_type
  vpcsgid        = module.vpc.mysgid
  subnetid       = module.vpc.mysubnetid
  keyname        = var.key_name

  tags = {
    Project = var.project
    Env     = var.environment
    Owner   = var.owner
  }
}