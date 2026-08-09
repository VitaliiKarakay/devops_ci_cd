terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "s3_backend" {
  source      = "../modules/s3-backend"
  bucket_name = var.backend_bucket_name
  table_name  = var.backend_table_name
}
