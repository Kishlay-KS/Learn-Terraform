provider "aws" {
  region     = "ap-south-1"
  access_key = ""
  secret_key = ""
}
resource "aws_security_group" "web_sg" {
  name        = "server-web-sg"
  description = "Allow HTTP and SSH inbound traffic"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web-server" {

  ami = "ami-0e38835daf6b8a2b9"

  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.web_sg.id]

  key_name = "vm_key"

  security_groups             = ["default"]
  user_data                   = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
    
    cat << 'EOT' > /var/www/html/index.html
    ${file("index.html")}
    EOT
  EOF
  user_data_replace_on_change = true
  tags = {
    Name = "Sample-Web-Server"
  }
}


output "website_address" {
  value       = "http://${aws_instance.web-server.public_ip}"
  description = "Click this URL to view your static webpage"
}