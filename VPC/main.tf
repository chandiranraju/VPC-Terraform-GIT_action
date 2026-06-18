variable "vpc_cidr" {}
variable "public_subnets" {}

# Create VPC
resource "aws_vpc" "vpc_dev" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default" # Default tenancy allows instances to run on shared hardware. You can also specify "dedicated" for dedicated hardware.
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "main"
    terraform = "true"
    environment = "dev"
  }
}

#Create subnet
# Create Public Subnet
resource "aws_subnet" "public_subnet" {

  for_each = var.public_subnets
  vpc_id                  = aws_vpc.vpc_dev.id
  cidr_block              = each.value
  map_public_ip_on_launch = true # Automatically assign public IPs to instances launched in this subnet
  availability_zone       = data.aws_availability_zones.available_zones.names[index(keys(var.public_subnets), each.key)] 
  # Specify the availability zone for the subnet
  tags = {
    Name        = "public-subnet-${each.key}"
    terraform   = "true"
    environment = "dev"
  }
}
