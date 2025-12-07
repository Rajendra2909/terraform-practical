terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.25.0"
    }
  }
}

provider "aws" {
  # Configuration options
  region = "ap-south-1"
}
resource "aws_instance" "main" {
  ami = "ami-02b8269d5e85954ef"
  instance_type = "t3.micro"
}