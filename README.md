# Strapi Deployment on AWS EC2 using Terraform

This repository demonstrates how to provision an AWS EC2 instance using Terraform with a modular structure and deploy Strapi (Node.js headless CMS) on the instance. The project covers both manual EC2 understanding and Infrastructure as Code using Terraform.

---

## Demo Video

Loom Walkthrough: <ADD_LOOM_VIDEO_LINK_HERE>

---

## Overview

The project includes:

- Terraform modules for reusable infrastructure
- Automatic SSH key pair generation using Terraform
- EC2 provisioning with security groups
- SSH access using generated PEM key
- Strapi v5 installation and execution on EC2

---

## AWS Concepts Used

- Region and Availability Zones
- Virtual Private Cloud (Default VPC)
- Security Groups
- EC2 Instance
- Key Pair (SSH)
- Public IP addressing

---

## Repository Structure

terraform/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── modules/
│ ├── keypair/
│ │ ├── main.tf
│ │ ├── variables.tf
│ │ └── outputs.tf
│ └── ec2/
│ ├── main.tf
│ ├── variables.tf
│ └── outputs.tf
├── keys/ # Generated locally (gitignored)
└── .terraform/ # Terraform cache (gitignored)


---

## Prerequisites

- AWS Account
- AWS CLI configured
- Terraform version 1.4 or higher
- Git
- SSH client

---

## Terraform Configuration

### Initialize Terraform

```bash
terraform init
Create variables file
cp terraform.tfvars.example terraform.tfvars
Edit terraform.tfvars:

project_name     = "strapi-ec2"
instance_type    = "t3.micro"
allowed_ssh_cidr = "<YOUR_PUBLIC_IP>/32"
pem_path         = "./keys/strapi-ec2.pem"
Plan and Apply
terraform plan
terraform apply -auto-approve
Terraform will:

Generate an RSA key pair

Save the PEM file locally

Create a security group

Launch an EC2 instance

SSH into EC2
ssh -i terraform/keys/strapi-ec2.pem ubuntu@<EC2_PUBLIC_IP>
Install Strapi on EC2
Install Node.js using nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
source ~/.bashrc
nvm install 20
nvm use 20
Create Strapi Application
npx create-strapi-app@latest my-strapi --quickstart
If dependency installation fails due to memory constraints, swap memory can be enabled.

Run Strapi (Strapi v5)
cd my-strapi
HOST=0.0.0.0 PORT=1337 npm run develop
Access Strapi UI
Open the following URL in a browser:

http://43.205.109.173/:1337/admin
