variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "allowed_ssh_cidr" {
  description = "Your public IP in CIDR, e.g. 1.2.3.4/32"
  type        = string
}

variable "project_name" {
  type    = string
  default = "strapi-ec2"
}

