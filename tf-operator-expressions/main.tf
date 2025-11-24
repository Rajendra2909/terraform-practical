

terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.19.0"
    }
  }
}

provider "aws" {
  # Configuration option
  region = "ap-south-1"
}

## Lists (Arrays)
variable "instance_type" {
    type = list(string)
    default = [ "t3.micro", "t3.small", "t3.large" ]  
}

##Maps (Key-Value Pairs)---Region-based AMI selection and Environment-based configuration
variable "ami_list" {
    type = map(string)
    default = {
      "ubuntu" = "ami-02b8269d5e85954ef"
      "amazon_linux" = "ami-01760eea5c574eb86"
    }
  
}

##Objects Complex configurations (e.g., server specs)--Input to modules--Multi-attribute local variables
variable "server_config" {
    type = object({
      name = string
      cpu = number
      memory = number
      tags = list(string) 
    })
    default = {
      name = "app-server"
      cpu = 2
      memory = 4
      tags = [ "application", "frontend" ]
    }
  
}

## For expression Transform list
locals {
  names = ["raju", "trushna", "aditya", "tharun"]
  upperCase = [for name in local.names: upper(name)]
}

## For expression for Filter values

locals {
  numbers = [1, 2, 3, 4, 5]
  number_odds = [for number in local.numbers: number if number%2 == 0]
}

## calculation
locals {
  mul = 2 * 2
  add = 2 + 2

  cal = [local.mul, local.add]

}
output "cal_number" {
    value = local.cal
  
}

# Use locals for computed values
# Use maps/objects for environment-specific config
# Prefer for_each over count for resource tracking
# Keep expressions readable using locals
# Validate data types using variable { type = ... }