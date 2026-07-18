terraform {
  backend "s3" {
    bucket         = "your-unique-final-project-state-bucket"
    key            = "final-project/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "final-project-terraform-locks"
    encrypt        = true
  }
}
