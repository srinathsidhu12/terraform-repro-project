provider "aws" {
  region = "ap-south-1"
}


#vpc_module

module "vpc" {
  source      = "/home/ubuntu/sample_terraform_project/modules/vpc"
  vpc_name    = "${var.vpc_name}-${terraform.workspace}"
  vpc_cidr    = var.vpc_cidr
  subnet_name = "${var.subnet_name}-${terraform.workspace}"
  subnet_cidr = var.subnet_cidr
}

#vpc_module

module "ec2" {
  source        = "/home/ubuntu/sample_terraform_project/modules/ec2"
  ami           = var.ami
  instance_name = "${var.instance_name}-${terraform.workspace}"
  instance_type = var.instance_type
  vpc_id        = module.vpc.vpc_id
  subnet_id     = module.vpc.subnet_id
}

#s3_module
module "s3" {
  source      = "/home/ubuntu/sample_terraform_project/modules/s3"
  bucket_name = "${var.bucket_name}-${terraform.workspace}"
}

