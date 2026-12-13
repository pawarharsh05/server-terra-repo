provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr             = var.vpc_cidr
  public_subnet_1_cidr = var.public_subnet_1_cidr
  public_subnet_2_cidr = var.public_subnet_2_cidr
  private_subnet_cidr  = var.private_subnet_cidr
}

module "ec2" {
  source = "./modules/vpc/ec2"

  vpc_id      = module.vpc.vpc_id
  public_1_id = module.vpc.public_1_id
  public_2_id = module.vpc.public_2_id
  private_id  = module.vpc.private_id
  admin_cidr  = var.admin_cidr
}