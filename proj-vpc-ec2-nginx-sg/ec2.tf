# create EC2 instance in public subnet or private subnet
resource "aws_instance" "nginx-server" {
    ami             = "ami-00af95fa354fdb788"
    instance_type   = "t3.small"
    subnet_id       = aws_subnet.sb_custom_public.id
    vpc_security_group_ids = [aws_security_group.sg_nginx_server.id]
    associate_public_ip_address = true

    user_data = <<-EOF
                #!/bin/bash
                sudo yum install nginx -y
                sudo systemctl start nginx
                EOF
    tags = {
      Name = "nginx-server"
    }
}