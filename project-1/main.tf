provider "aws" {
    region = "us-east-1"
}

module "vpc" {
    source = "./module/vpc"
}

module "sg" {
    source = "./module/sg"
}

module "s3" {
    source = "./module/s3"
}

module "rds" {
    source = "./module/rds"
}

module "sns" {
    source = "./module/sns"
}

module "ec2" {
    source = "./module/ec2"
}

module "cloudwatch" {
    source = "./module/cloudwatch"
}
