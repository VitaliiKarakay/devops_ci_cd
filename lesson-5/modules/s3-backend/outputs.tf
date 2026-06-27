output "s3_bucket_id" {
  description = "ID of the Terraform state bucket."
  value       = aws_s3_bucket.terraform_state.id
}

output "s3_bucket_url" {
  description = "URL of the Terraform state bucket."
  value       = "s3://${aws_s3_bucket.terraform_state.bucket}"
}

output "dynamodb_table_name" {
  description = "Name of the Terraform lock table."
  value       = aws_dynamodb_table.terraform_locks.name
}

