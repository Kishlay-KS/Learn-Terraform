provider "aws" {
  region     = var.aws_region
  access_key = ""
  secret_key = ""
}

module "frontend" {
  source = "./modules/ec2"

  project_name  = var.project_name
  ami_id        = "ami-0e38835daf6b8a2b9"
  instance_type = "t3.micro"
  key_name      = "vm_key"

  html_content = file("${path.module}/website/index.html")
  css_content  = file("${path.module}/website/style.css")
  js_content   = file("${path.module}/website/script.js")
}