output "terraform_state_bucket_url" {
  description = "URL of the created Terraform state bucket."
  value       = module.s3_backend.s3_bucket_url
}

output "terraform_lock_table_name" {
  description = "Name of the created Terraform state lock table."
  value       = module.s3_backend.dynamodb_table_name
}
