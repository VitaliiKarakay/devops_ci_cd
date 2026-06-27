output "terraform_state_bucket_url" {
  description = "URL of the S3 bucket used for Terraform state."
  value       = module.s3_backend.s3_bucket_url
}

output "terraform_lock_table_name" {
  description = "Name of the DynamoDB table used for Terraform locking."
  value       = module.s3_backend.dynamodb_table_name
}

output "vpc_id" {
  description = "ID of the created VPC."
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets."
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets."
  value       = module.vpc.private_subnet_ids
}

output "ecr_repository_url" {
  description = "URL of the ECR repository."
  value       = module.ecr.repository_url
}

