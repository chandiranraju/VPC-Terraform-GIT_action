module "vpc" {
  source            = "./vpc"
  vpc_cidr          = var.vpc_cidr
  public_subnet_web = var.public_subnet_web
  public_subnet_app = var.public_subnet_app
}
