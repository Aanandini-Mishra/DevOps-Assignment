terraform {
  backend "s3" {
    bucket         = "devops-assign-aanandini-5084"
    key            = "dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }
}