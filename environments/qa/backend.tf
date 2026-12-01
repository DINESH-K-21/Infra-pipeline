terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket = "my-terraform-bucket-1-12"
    key    = "environments/qa/terraform.tfstate"
    region = "ap-southeast-1"
  }
}


provider "aws" {
  region = var.region
}