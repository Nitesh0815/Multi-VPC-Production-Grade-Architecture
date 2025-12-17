terraform {
  backend "s3" {
    bucket  = "my-terraform-state-bucket-1508"
    key     = "prod/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
    # use_lockfile = true # Use this if on Terraform 1.11+ for native S3 locking
  }
}