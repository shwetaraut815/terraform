terraform {
    backend "s3" {
        bucket = "my-tf-state-backend-bucket"
        key  = "dev/"
        region = "us-east-1"
       #dynamodb_table = "terraform_locks"
       #encrypt =true
    }
}