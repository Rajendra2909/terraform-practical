ec2_config = [
  {
    ami           = "ami-02b8269d5e85954ef"   #ubuntu
    instance_type = "t3.micro"
  },
  {
    ami           = "ami-01760eea5c574eb86"   # amazon linux
    instance_type = "t3.small"
  }
]

# key=value
ec2_map = {
  ubuntu = {
    ami           = "ami-02b8269d5e85954ef"
    instance_type = "t3.micro"
  }
  amazon_linux = {
    ami           = "ami-01760eea5c574eb86"
    instance_type = "t3.small"
  }
}
