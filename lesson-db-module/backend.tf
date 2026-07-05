terraform {
  backend "s3" {
    bucket         = "your-unique-lesson-db-module-state-bucket"
    key            = "lesson-db-module/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "lesson-db-module-terraform-locks"
    encrypt        = true
  }
}
