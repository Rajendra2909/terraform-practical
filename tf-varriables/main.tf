terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.17.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "myec" {
    ami = "ami-01760eea5c574eb86"
    instance_type = var.aws_ec2_instance
    
    root_block_device {
      delete_on_termination = "true"
      volume_type = var.ec2_config.v_type
      volume_size = var.ec2_config.v_size
    }

    tags = merge(var.additional_tags, {
        Name = "variable-server"
    })
}
