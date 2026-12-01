variable "ami_id" {
    type = string
    description = "Ami id of my ec2"
}

variable "instance_type" {
    type = string
    description = "Instance type of my ec2"
}

variable "subnet_id_ec2" {
    type = string
    description = "Subnet id of my ec2"
}
variable "ec2_count" {
    type = string
    description = "Count of my ec2"
}

variable "env" {
    type = string
    description = "what env we are creating ( dev , qa , production )"
}