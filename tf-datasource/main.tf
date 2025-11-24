terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.18.0"
    }
  }
}
provider "aws" {
  region = "ap-south-1"
}
# create datasouce to list ami
data "aws_ami" "listing_ami" {
     most_recent = true
     filter {
       name = "name"
       values = ["amzn2-ami-hvm-*-x86_64-gp2"]
     }
     owners = ["amazon"] 
}
#Get output of AMI ID
output "aws_ami_list" {
    value = data.aws_ami.listing_ami.id 
}

data "aws_vpc" "list_vpc" {
    tags = {
      name = "default"
      env = "test"
    }
}

output "aws_vpc_list" {
    value = data.aws_vpc.list_vpc.id
}

data "aws_subnets" "list_subnets" {
    filter {
      name = "availability-zone"
      values = ["ap-south-1a"]
    }
    filter {
      name = "vpc-id"
      values = [data.aws_vpc.list_vpc.id]
    } 
}

output "subnet-list" {
  value = data.aws_subnets.list_subnets.ids
}

#create instance from AMI ID
resource "aws_instance" "data-source" {
    ami = data.aws_ami.listing_ami.id
    instance_type = "t3.micro"
    subnet_id = data.aws_subnets.list_subnets.ids[0]
      
    tags = {
        Name = "data-server"
    }
}
