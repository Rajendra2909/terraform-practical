resource "aws_security_group" "sg_nginx_server" {
  vpc_id        = aws_vpc.custom_vpc.id

  # Inbound rule for nginx server
  ingress {
    from_port   = "80"
    to_port     = "80"
    protocol    = "tcp"
    cidr_blocks  = ["0.0.0.0/0"]
  }

  # Outbound rule for nginx server
  egress {
    from_port   = "0"
    to_port     = "0"
    protocol    = "-1"
    cidr_blocks  = ["0.0.0.0/0"]
  }
  tags          = {
    Name        = "sg_nginx_server"
  }
}