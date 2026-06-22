variable "aws_region" {
  description = "This is the region for AWS"
  default     = "ap-south-1"
}

variable "key" {
  description = "This is the username"
  default     = ""
}

variable "password" {
  description = "Password for username"
  default     = ""
}

variable "ami_id" {
  description = "ami id"
  default     = "ami-0e38835daf6b8a2b9"
}

variable "instance_type" {
  description = "instance type"
  default     = "t3.micro"
}

variable "project_name" {
  description = "project name"
  default     = "Kishlay-Project"
}
