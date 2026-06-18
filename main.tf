module "vpc" {
    source = "./vpc"
    vpc_cidr = var.vpc_cidr
    public_subnets = var.public_subnets
  
}

