terraform {
  backend "s3" {
    bucket         = "your-terraform-state-bucket7723"
    key            = "client-vpn/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}