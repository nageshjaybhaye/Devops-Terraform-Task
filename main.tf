terraform {
  required_version = ">= 0.15.0"
  required_providers {
    aws = {
      version = ">= 4.33.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source      = "./modules/vpc"
  region      = var.region
  environment = var.environment
  vpc_conf    = var.vpc_conf
}

module "ec2" {
  source             = "./modules/ec2"
  environment        = var.environment
  ec2_conf           = var.ec2_conf
  vpc_conf           = var.vpc_conf
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnets_ids
  private_subnet_ids = module.vpc.private_app_subnets_ids
  environment_tag    = var.environment
  private_subnet_list = module.vpc.private_app_subnets_ids
}

module "s3" {
  source      = "./modules/s3"
  region      = var.region
  environment = var.environment
  s3_conf     = var.s3_conf
}
