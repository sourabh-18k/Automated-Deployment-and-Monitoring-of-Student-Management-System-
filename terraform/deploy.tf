// Top-level Terraform that invokes modules for VPC, EC2, and RDS.
// Update variables (AMI id, key_name, db_password) before apply.

module "vpc" {
  source = "./modules/vpc"
  vpc_cidr = "10.0.0.0/16"
}

module "ec2" {
  source = "./modules/ec2"
  ami = var.app_ami
  instance_type = var.app_instance_type
  subnet_id = module.vpc.public_subnet_id
  vpc_id = module.vpc.vpc_id
  key_name = var.ssh_key_name
}

module "rds" {
  source = "./modules/rds"
  db_password = var.db_password
  subnet_ids = [module.vpc.public_subnet_id]
}

output "app_public_ip" {
  value = module.ec2.app_public_ip
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}
