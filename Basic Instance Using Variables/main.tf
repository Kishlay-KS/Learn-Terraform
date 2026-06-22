provider "aws" {
  region     = var.aws_region
  access_key = var.key
  secret_key = var.password
}

resource "aws_instance" "joyita" {
  ami             = var.ami_id
  instance_type   = var.instance_type
  key_name        = "vm_key"
  security_groups = ["default"]
  tags = {
    Name = var.project_name
  }
}