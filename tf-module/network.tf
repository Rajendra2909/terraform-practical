provider "aws" {
  region = "ap-south-1"
}
data "aws_availability_zones" "available" {
    state = "available"
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.5.0"

  name = "module-vpc"
  cidr = "10.10.0.0/16"

  azs = slice(data.aws_availability_zones.available.names, 0, length(data.aws_availability_zones.available.names) )

  private_subnet_names = [for az in slice(data.aws_availability_zones.available.names, 0, length(data.aws_availability_zones.available.names)) : "private-${az}"]
  public_subnet_names = [for az in slice(data.aws_availability_zones.available.names, 0, length(data.aws_availability_zones.available.names)) : "public-${az}"]
  private_subnets = ["10.10.0.0/24", "10.10.1.0/24"]
  public_subnets  = ["10.10.2.0/24", "10.10.3.0/24"]

  tags = {
    Project = "module-vpc"
  }
}