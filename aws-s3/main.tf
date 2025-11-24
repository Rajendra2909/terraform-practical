terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.17.0"
    }
  
    random = {
      source = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "aws" {
    region = var.region
 }

resource "random_id" "random-details" {
    byte_length = 8
}
resource "aws_s3_bucket" "terraform-bucket" {
    bucket = "my-first-terraform-bucket-${random_id.random-details.hex}"  
}
resource "aws_s3_object" "data-uploading" {
    bucket = aws_s3_bucket.terraform-bucket.bucket
    key = "testing/data.txt"
    source = "test.txt"
  }