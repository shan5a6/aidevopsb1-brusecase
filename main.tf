terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source           = "./modules/vpc"
  version          = "1.0.0"
  myvpc_name       = "dvs-aidevops-b1-vpc-${var.environment}"
  myvpc_cidr       = var.vpc_cidr
  myigw_name       = "dvs-aidevops-b1-igw-${var.environment}"
  myroute_name     = "dvs-aidevops-b1-route-${var.environment}"
  mypubsubnet_name = "dvs-aidevops-b1-pubsubnet-${var.environment}"
  mypubsubnet_cidr = var.public_subnet_cidr
  myprivsubnet_name = "dvs-aidevops-b1-privsubnet-${var.environment}"
  myprivsubnet_cidr = var.private_subnet_cidr
  mysecgroup_name  = "dvs-aidevops-b1-sg-${var.environment}"
  project          = var.project
  costcode         = var.costcode
  environment      = var.environment
  owner            = var.owner
}

module "ec2" {
  source         = "./modules/ec2"
  version        = "1.0.0"
  myserver_name  = "dvs-aidevops-b1-ec2-${var.environment}"
  instance_type  = var.instance_type
  keyname        = var.key_name
  vpcsgid        = module.vpc.mysgid
  subnetid       = module.vpc.mypubsubnetid
  project        = var.project
  costcode       = var.costcode
  environment    = var.environment
  owner          = var.owner
}