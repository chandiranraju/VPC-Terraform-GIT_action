terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
    }
  }
  backend "s3" {
  bucket = "terraform-remote-backend-s3-993912191368-ap-south-1-an" # Name of the S3 bucket to store the state file
  key    = "dev/terraform.tfstate" # Path within the bucket to store the state file
  region = "ap-south-1"
}
}

provider "aws" {
  region = "ap-south-1"
  profile = "default"
shared_credentials_files = ["~/.aws/credentials"]
  default_tags {
    tags = {
      Environment = "dev"
      Project     = "code_terraform"
    }
  }
}

