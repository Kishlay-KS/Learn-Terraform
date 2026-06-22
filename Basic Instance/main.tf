provider "aws" {
  region     = "ap-south-1"
  access_key = ""
  secret_key = ""
}

resource "aws_instance" "linux-VM" {

  ami = "ami-0e38835daf6b8a2b9"

  instance_type = "t3.micro"

  key_name = "your-key"

  security_groups = ["default"]

  tags = {
    Name = "Your-linux-VM"
  }
}