# Fayl 4 - Terraform State-in S3 bucket-də saxlanması
terraform {
  backend "s3" {
    bucket = "ferid-lab5-tfstate"
    key    = "lab5/terraform.tfstate"
    region = "eu-north-1"
  }
}
