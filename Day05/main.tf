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

resource "aws_instance" "example" {
  ami           = "ami-0028af9e4c352ac53" # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.subnet.id

  tags = {
    Environment = var.environment
    Name        = "${var.environment}-instance"
  }
}

variable "environment" {
  default = "dev"
}

# Create a VPC
resource "aws_vpc" "example" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name        = "${var.environment}-vpc"
    Environment = var.environment
  }
}

# Create a subnet in the VPC
resource "aws_subnet" "subnet" {
  vpc_id            = aws_vpc.example.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name        = "${var.environment}-subnet"
    Environment = var.environment
  }
}

# Create an S3 bucket
resource "aws_s3_bucket" "example" {
  bucket = "chaithra-tf-test-bucket-187654"

  tags = {
    Name        = "${var.environment}-bucket"
    Environment = var.environment
  }
}
