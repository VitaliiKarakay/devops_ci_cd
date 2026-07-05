terraform {
  backend "s3" {
    bucket         = "your-unique-lesson-8-9-state-bucket"
    key            = "lesson-8-9/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "lesson-8-9-terraform-locks"
    encrypt        = true
  }
}
