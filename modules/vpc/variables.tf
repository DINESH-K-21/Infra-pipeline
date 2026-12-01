variable "vpc_cidr" {
    type = string
    description = "vpc cidr"
}

variable "env" {
    type = string
    description = "what env we are creating ( dev , qa , production )"
}

variable "subnet_cidr_block" {
    type = string
    description = "subnet cidr"
}

variable "subnet_az" {
    type = string
    description = "az of vpc"
}

 