terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.22.1"
    }
  }
}
provider "aws" {
    region = "ap-south-1"  
}
resource "aws_security_group" "main" {
  name = "my_sg"
  ingress {
    from_port = "443"
    to_port = "443"
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_instance" "main" {
  ami = "ami-0d176f79571d18a8f"
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.main.id]
## create instance after security group creation.
  depends_on = [ aws_security_group.main ]

  lifecycle {
### Creating new instanec before it destroying
    #create_before_destroy = true
### preventing destroy the resources
    #prevent_destroy = true
### refresh if anything changes happened in aws security resources.
    replace_triggered_by = [ aws_security_group.main, aws_security_group.main.ingress ]
  }
}