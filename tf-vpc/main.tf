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

# create custom VPC 
resource "aws_vpc" "custom_vpc" {
    cidr_block = "10.10.0.0/16"
    region = "ap-south-1"
    tags = {
      Name = "custom_vpc"
    }  
}

# create private subnet in custom vpc
resource "aws_subnet" "sb_custom_private" {
    vpc_id = aws_vpc.custom_vpc.id
    cidr_block = "10.10.10.0/24"
    tags = {
        Name = "sb_custom_private"
    }
}

# create public subnet in custom vpc
resource "aws_subnet" "sb_custom_public" {
    vpc_id = aws_vpc.custom_vpc.id
    cidr_block = "10.10.20.0/24"
    tags = {
        Name = "sb_custom_public"
    }
}

#create internet gateway for custom vpc
resource "aws_internet_gateway" "igw_custom" {
    vpc_id = aws_vpc.custom_vpc.id
    tags = {
      Name = "igw_custom"
    }
}
# create route table for custom VPC
resource "aws_route_table" "rt_custom" {
    vpc_id = aws_vpc.custom_vpc.id
    route{
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw_custom.id
    }
    tags = {
        Name = "rt_custom"
    }
}
# Association of route table to public subnet
resource "aws_route_table_association" "assocate_public_subnet" {
    subnet_id = aws_subnet.sb_custom_public.id
    route_table_id = aws_route_table.rt_custom.id
}
# create EC2 instance in public subnet or private subnet
resource "aws_instance" "vpc_instance" {
    ami = "ami-00af95fa354fdb788"
    instance_type = "t3.small"
    subnet_id = aws_subnet.sb_custom_public.id
    tags = {
      Name = "vpc_instance"
    }
}