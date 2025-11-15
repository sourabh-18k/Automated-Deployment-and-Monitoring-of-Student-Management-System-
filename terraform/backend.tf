

terraform {
  backend "s3" {
    bucket         = "your-terraform-state-bucket"
    key            = "student-management-system/terraform.tfstate"
    region         = var.region
    dynamodb_table = "your-terraform-lock-table"
  }
}
