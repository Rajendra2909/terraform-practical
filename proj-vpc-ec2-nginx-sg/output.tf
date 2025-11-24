output "instance_public_ip" {
    description = "nginx instance public ip"
    value = aws_instance.nginx-server.public_ip
}
output "nginx_instance_url" {
    description = "URL for accessing nginx from browser"
    value = "http://${aws_instance.nginx-server.public_ip}"  
}