    terraform {
    required_providers {
        aws = {
        source = "hashicorp/aws"
        version = "6.17.0"
        }
    }
    backend "s3" {
        bucket = "my-first-terraform-bucket-02dcdcaa51b2d58e"
        key = "terraform.tfstate"
        region = "ap-south-1"
    }
    }

    provider "aws" {
        region = "ap-south-1"
    }
    resource "aws_instance" "myec" {
        ami = "ami-02d26659fd82cf299"
        instance_type = "t3.small"
        
        tags = {
            Name = "variable-server"
        }
    }