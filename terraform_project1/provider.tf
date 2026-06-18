terraform {
      required_version = "~> 1.9.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.50.0"
      # The version constraint "~> 6.50.0" allows for any version in the 6.x series that is greater than or equal to 6.50.0, but less than 7.0.0.
    }
  }
  backend "s3" {
    bucket = "terraform-remote-backend-s3-993912191368-ap-south-1-an" # Name of the S3 bucket to store the state file
    key    = "dev/terraform.tfstate" # Path within the bucket to store the state file
    region = "ap-south-1"
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "ap-south-1"
  profile = "default"  # Specify the AWS CLI profile (contains access keys) to use
    default_tags {
    tags = {
      Environment = "dev"
      Project     = "code_terraform"
    }
}
}
