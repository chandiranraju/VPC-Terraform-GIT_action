module "vpc" {
    source = "./terraform_project1/vpc"
    vpc_cidr = var.vpc_cidr
    
  
}

