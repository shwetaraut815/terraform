terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "./modules/vpc"
}

module "sg" {
  source = "./modules/sg"
}

module "s3" {
  source = "./modules/s3"
}

module "rds" {
  source = "./modules/rds"
}

module "sns" {
  source = "./modules/sns"
}

module "ec2" {
  source = "./modules/ec2"
}

module "cloudwatch" {
  source = "./modules/cloudwatch"
}
