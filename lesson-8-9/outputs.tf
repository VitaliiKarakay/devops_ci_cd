output "terraform_state_bucket_url" {
  description = "URL of the S3 bucket used for Terraform state."
  value       = module.s3_backend.s3_bucket_url
}

output "terraform_lock_table_name" {
  description = "Name of the DynamoDB lock table."
  value       = module.s3_backend.dynamodb_table_name
}

output "vpc_id" {
  description = "ID of the VPC."
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of public subnets."
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of private subnets."
  value       = module.vpc.private_subnet_ids
}

output "ecr_repository_url" {
  description = "URL of the ECR repository."
  value       = module.ecr.repository_url
}

output "eks_cluster_name" {
  description = "Name of the EKS cluster."
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "Endpoint of the EKS cluster."
  value       = module.eks.cluster_endpoint
}

output "jenkins_namespace" {
  description = "Namespace where Jenkins was installed."
  value       = module.jenkins.namespace
}

output "jenkins_url" {
  description = "URL used to access Jenkins."
  value       = module.jenkins.jenkins_url
}

output "argocd_namespace" {
  description = "Namespace where Argo CD was installed."
  value       = module.argo_cd.namespace
}

output "argocd_server_url" {
  description = "URL used to access Argo CD."
  value       = module.argo_cd.argocd_url
}
