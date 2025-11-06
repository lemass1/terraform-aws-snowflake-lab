terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket        = "tf-state-yourusername"
    key           = "terraform.tfstate"
    region        = "us-east-2"
    encrypt       = true
    use_lockfile  = true
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "lab_bucket" {
  bucket_prefix = "tf-lab-bucket-"
  acl           = "private"

  tags = {
    Name        = "TerraformLabBucket"
    Environment = "Dev"
  }
}
