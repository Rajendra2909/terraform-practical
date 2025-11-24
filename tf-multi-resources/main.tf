terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.19.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

locals {
  project = "demo"
}

resource "aws_vpc" "custom_vpc" {
    cidr_block = "10.0.0.0/16"
    region = "ap-south-1"
    tags = {
      Name = "custom_vpc"
    }
}

## creating 2 subnets in same VPC with respective cidr block 

resource "aws_subnet" "custom_subnet" {
    vpc_id = aws_vpc.custom_vpc.id
    cidr_block = "10.0.${count.index}.0/24"
    count = 2
    tags = {
      Name = "${local.project}-subnet-${count.index}"
    }
  
}

## creating 4 instance in to same subnets.
# resource "aws_instance" "ec2-instance" {
#     ami = "ami-02b8269d5e85954ef"
#     instance_type = "t3.micro"
#     count = 4
#     subnet_id = element(aws_subnet.custom_subnet[*].id, count.index % length(aws_subnet.custom_subnet))
#     # 0 % 2 = 0
#     # 1 % 2 = 1
#     # 2 % 2 = 0
#     # 3 % 2 = 1
#     tags = {
#       Name = "${local.project}-instance-${count.index}"
#     }
  
# }

# creating 2 instance with different OS.check " 

# resource "aws_instance" "differ_os" {
#     count = length(var.ec2_config)
#     ami = var.ec2_config[count.index].ami
#     instance_type = var.ec2_config[count.index].instance_type
#     subnet_id = element(aws_subnet.custom_subnet[*].id, count.index % length(aws_subnet.custom_subnet)) 
#     tags = {
#         Name = "${local.project}-instance-${count.index}"
#     } 
# }

# creating 2 instances with for_each

resource "aws_instance" "sample_each" {
    for_each = var.ec2_map

    ami = each.value.ami
    instance_type = each.value.instance_type
    subnet_id = element(aws_subnet.custom_subnet[*].id, index(keys(var.ec2_map),each.key) % length(aws_subnet.custom_subnet))
    tags = {
      Name = "${local.project}-instance-${each.key}"
    }
  
}