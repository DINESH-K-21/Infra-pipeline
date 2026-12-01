resource "aws_instance" "my-ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id_ec2
  count         = var.ec2_count

  tags = {
    Name = "${var.env}-ec2-${count.index}"
    Env  = var.env
  }
}