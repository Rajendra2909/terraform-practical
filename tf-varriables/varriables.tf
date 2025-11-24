variable "aws_ec2_instance" {
    description = "what type of ec2 instance do you want to create?"
    type = string
    validation {
      condition = var.aws_ec2_instance=="t2.micro" || var.aws_ec2_instance=="t3.micro"
      error_message = "Invalid instance type! Please choose 't2.micro' or 't3.micro' (Free Tier eligible)."
    }
}

variable "ec2_config" {
    type = object({
      v_size = number
      v_type = string
    })
    default = {
      v_size = 20
      v_type = "gp2"
    }
}
variable "additional_tags" {
    type = map(string)
    default = {}
}