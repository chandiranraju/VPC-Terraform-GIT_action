output "dev_vpc_output" {
  value = aws_vpc.vpc_dev.id
}

# Pick available AZs automatically
data "aws_availability_zones" "available_zones" {
  state = "available"
}

