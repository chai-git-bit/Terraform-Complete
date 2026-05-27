terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Create a VPC
resource "aws_vpc" "example" {
  cidr_block = "10.0.0.0/16"
}

# Create an S3 bucket
resource "aws_s3_bucket" "example" {
  bucket = "chaithra-tf-test-bucket-187654"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}
