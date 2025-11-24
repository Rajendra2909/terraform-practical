This is complete config to work with this module.

UASAGE
```
provider "aws" {
  region = "ap-south-1"
}
module "vpc" {
  source = "./module/vpc"

  vpc_config = {
    cidr_block = "10.10.0.0/16"
    name = "your_VPC_NAME"
  }
  subnet_config = {
    public_subnet = {
      cidr_block = "10.10.1.0/24"
      az = "use_avz"
      public = true
    }

    private_subnet = {
      cidr_block = "10.10.2.0/24"
      az = "use_avz"
    }
  }
}

```