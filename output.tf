output "web_server_ip" {
  description = "Public IP of the web server"
  value       = aws_instance.web_server.public_ip
}

output "terraform_server_ip" {
  description = "Public IP of the terraform server"
  value       = aws_instance.terraform_server.public_ip
}
