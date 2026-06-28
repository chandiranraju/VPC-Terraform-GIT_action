variable "vpc_cidr" {}
variable "public_subnet_web" {}
variable "public_subnet_app" {}

# Create VPC
resource "aws_vpc" "vpc_dev" {
  cidr_block           = var.vpc_cidr
  instance_tenancy     = "default" # Default tenancy allows instances to run on shared hardware. You can also specify "dedicated" for dedicated hardware.
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name        = "main"
    terraform   = "true"
    environment = "dev"
  }
}

#Create Public Subnet
resource "aws_subnet" "public_subnet" {

  for_each                = { web = var.public_subnet_web, app = var.public_subnet_app }
  vpc_id                  = aws_vpc.vpc_dev.id
  cidr_block              = each.value
  map_public_ip_on_launch = true # Automatically assign public IPs to instances launched in this subnet #boolean
  availability_zone       = data.aws_availability_zones.available_zones.names[index(keys(var.public_subnet_web, var.public_subnet_app), each.key)]
  # Specify the availability zone for the subnet
  tags = {
    Name        = "public-subnet-${each.key}"
    terraform   = "true"
    environment = "dev"
  }
}

#create IGW
/*resource "aws_internet_gateway" "igw_dev" {
  vpc_id = aws_vpc.vpc_dev.id
  tags = {
    Name        = "main-igw"
    terraform   = "true"
    environment = "dev"
  }
}/*

#create NAT Gateway
/*resource "aws_eip" "nat_eip_dev" {
  
  tags = {
    Name        = "nat-eip-dev"
    terraform   = "true"
    environment = "dev"
  }
}*/

#create route table
/*resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.vpc_dev.id
  {
    route {
      cidr_block = "0.0.0.0/0"
      gateway_id = aws_internet_gateway.igw_dev.id
  }
  {
    route {
      cidr_block = "0.0.0.0/0
      nat_gateway_id = aws_nat_gateway.nat_gw_dev.id
      }
  tags = {
    Name        = "public-rt"
    terraform   = "true"
    environment = "dev"
  }
}*/