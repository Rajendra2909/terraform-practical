variable "vpc_config" {
    description = "To get CIDR and VPC Name from user"
    type = object({
      cidr_block = string
      name       = string
    })
    validation {
      condition = can(cidrnetmask(var.vpc_config.cidr_block))
      error_message = "Invalid CIDR format ${var.vpc_config.cidr_block}"
    }
}
## multiple subnet creatation and validation with segragation.
variable "subnet_config" {
   # sub1={cidr=.. az=..} sub2={} sub3={}
    description = "To get cidr and az details for subnet from user"
    type = map(object({
      cidr_block = string
      az = string 
      public = optional(bool, false)   # Public subnet validation
    }))
    validation {
       # sub1={cidr=} sub2={cidr=..}, [true, true, false]
      condition = alltrue([for subnet in var.subnet_config: can(cidrnetmask(subnet.cidr_block))])
      error_message = "Invalid CIDR Format"
    }
}