terraform {
  backend "s3" {
    bucket         = "tf-state-prod-itay"       # your S3 bucket for state
    key            = "network/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"     # reference the table we just created
  }
}
