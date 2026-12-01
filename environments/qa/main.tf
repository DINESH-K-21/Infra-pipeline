/*
module "vpc" {
  source            = "../../modules/vpc"
  vpc_cidr          = "11.0.0.0/16"
  subnet_cidr_block = "11.0.1.0/24"
  subnet_az         = "${var.region}a"
  env               = "qa"
}

module "ec2" {
  source        = "../../modules/ec2"
  ami_id        = "ami-09f69616fc92efe97"
  instance_type = "t3.micro"
  subnet_id_ec2 = module.vpc.subnet_id
  ec2_count     = 1
  env           = "qa"
}
*/