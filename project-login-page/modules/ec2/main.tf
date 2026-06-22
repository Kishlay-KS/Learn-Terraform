resource "aws_security_group" "web_sg" {
  name        = "${var.project_name}-web-sg"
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

resource "aws_instance" "web_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  # Injects the separate web files into the correct directory
  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
    
    cat << 'EOT' > /var/www/html/index.html
    ${var.html_content}
    EOT
    
    cat << 'EOT' > /var/www/html/style.css
    ${var.css_content}
    EOT
    
    cat << 'EOT' > /var/www/html/script.js
    ${var.js_content}
    EOT
  EOF
  
  user_data_replace_on_change = true

  tags = {
    Name = "${var.project_name}-server"
  }
}