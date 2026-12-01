resource "aws_vpc" "my-vpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name = "${var.env}-vpc"
  }
}

resource "aws_subnet" "my-vpc-subnet" {
  vpc_id     = aws_vpc.my-vpc.id
  cidr_block = var.subnet_cidr_block
  availability_zone = var.subnet_az

  tags = {
    Name = "${var.env}-vpc"
  }
}

output "subnet_id" {
  value = aws_subnet.my-vpc-subnet.id
  description = " subnet where my ec2 launch"
}