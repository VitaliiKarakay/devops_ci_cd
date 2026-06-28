terraform {
  backend "s3" {
    bucket         = "your-unique-lesson-7-state-bucket"
    key            = "lesson-7/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "lesson-7-terraform-locks"
    encrypt        = true
  }
}

