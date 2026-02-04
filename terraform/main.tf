module "keypair" {
  source       = "./modules/keypair"
  project_name = var.project_name
  pem_path     = "${path.module}/keys/${var.project_name}.pem"
}

module "ec2" {
  source           = "./modules/ec2"
  project_name     = var.project_name
  instance_type    = var.instance_type
  key_name         = module.keypair.key_name
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

