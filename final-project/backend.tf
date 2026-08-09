terraform {
  backend "s3" {
    bucket         = "vitalii-karakai-final-project-state-997916278468"
    key            = "final-project/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "final-project-terraform-locks"
    encrypt        = true
  }
}
