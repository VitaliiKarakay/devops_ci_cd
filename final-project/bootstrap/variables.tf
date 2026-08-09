variable "aws_region" {
  description = "AWS region for the Terraform state backend."
  type        = string
  default     = "us-west-2"
}

variable "backend_bucket_name" {
  description = "Name of the S3 bucket used for Terraform state."
  type        = string
  default     = "vitalii-karakai-final-project-state-997916278468"
}

variable "backend_table_name" {
  description = "Name of the DynamoDB table used for Terraform state locking."
  type        = string
  default     = "final-project-terraform-locks"
}
