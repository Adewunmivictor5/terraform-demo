# instance.tf

# Terraform Server
resource "aws_instance" "terraform_server" {
  ami                         = "ami-0c7217cdde317cfec" # Ubuntu 22.04 LTS us-east-1
  instance_type               = var.instance_type
  key_name                    = aws_key_pair.debobo_terraform1.key_name
  associate_public_ip_address = true
  monitoring                  = true

  vpc_security_group_ids = [aws_security_group.debsecurity.id]

  user_data                   = file("web.sh")
  user_data_replace_on_change = true

  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "terraform-server"
  }
}

# Web Server
resource "aws_instance" "web_server" {
  ami                         = "ami-0c7217cdde317cfec" # Ubuntu 22.04 LTS us-east-1
  instance_type               = var.instance_type
  key_name                    = aws_key_pair.debobo_terraform1.key_name
  associate_public_ip_address = true
  monitoring                  = true

  vpc_security_group_ids = [aws_security_group.debsecurity.id]

  user_data                   = file("web.sh")
  user_data_replace_on_change = true

  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "web-server"
  }
}
