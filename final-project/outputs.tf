output "terraform_state_bucket_url" {
  description = "URL of the S3 bucket used for Terraform state."
  value       = "s3://${var.backend_bucket_name}"
}

output "terraform_lock_table_name" {
  description = "Name of the DynamoDB table used for Terraform state locking."
  value       = var.backend_table_name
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

output "eks_node_group_name" {
  description = "Name of the EKS managed node group."
  value       = module.eks.node_group_name
}

output "rds_mode" {
  description = "Database deployment mode."
  value       = module.rds.mode
}

output "rds_endpoint" {
  description = "Writer endpoint of the database."
  value       = module.rds.endpoint
}

output "rds_reader_endpoint" {
  description = "Reader endpoint for Aurora."
  value       = module.rds.reader_endpoint
}

output "rds_security_group_id" {
  description = "Security group ID attached to the database."
  value       = module.rds.security_group_id
}

output "rds_subnet_group_name" {
  description = "Subnet group used by the database."
  value       = module.rds.db_subnet_group_name
}

output "rds_parameter_group_name" {
  description = "Parameter group created for the selected DB mode."
  value       = coalesce(module.rds.cluster_parameter_group_name, module.rds.parameter_group_name)
}

output "jenkins_namespace" {
  description = "Namespace where Jenkins is installed."
  value       = module.jenkins.namespace
}

output "jenkins_url" {
  description = "Cluster-local Jenkins URL."
  value       = module.jenkins.jenkins_url
}

output "argocd_namespace" {
  description = "Namespace where Argo CD is installed."
  value       = module.argo_cd.namespace
}

output "argocd_server_url" {
  description = "Cluster-local Argo CD URL."
  value       = module.argo_cd.argocd_url
}

output "monitoring_namespace" {
  description = "Namespace where Prometheus and Grafana are installed."
  value       = module.monitoring.namespace
}

output "grafana_service_name" {
  description = "Grafana service name."
  value       = module.monitoring.grafana_service_name
}

output "prometheus_service_name" {
  description = "Prometheus service name."
  value       = module.monitoring.prometheus_service_name
}
