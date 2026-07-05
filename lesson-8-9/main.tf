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
  source      = "./modules/s3-backend"
  bucket_name = var.backend_bucket_name
  table_name  = var.backend_table_name
}

module "vpc" {
  source             = "./modules/vpc"
  vpc_cidr_block     = var.vpc_cidr_block
  public_subnets     = var.public_subnets
  private_subnets    = var.private_subnets
  availability_zones = var.availability_zones
  vpc_name           = var.vpc_name
  cluster_tag        = var.cluster_name
}

module "ecr" {
  source       = "./modules/ecr"
  ecr_name     = var.ecr_name
  scan_on_push = var.scan_on_push
}

module "eks" {
  source             = "./modules/eks"
  cluster_name       = var.cluster_name
  kubernetes_version = var.kubernetes_version
  subnet_ids         = module.vpc.private_subnet_ids
  node_subnet_ids    = module.vpc.private_subnet_ids
  cluster_role_name  = var.cluster_role_name
  node_role_name     = var.node_role_name
  node_group_name    = var.node_group_name
  desired_size       = var.node_desired_size
  min_size           = var.node_min_size
  max_size           = var.node_max_size
  instance_types     = var.node_instance_types

  depends_on = [module.vpc]
}

module "jenkins" {
  source = "./modules/jenkins"

  cluster_name                       = module.eks.cluster_name
  cluster_endpoint                   = module.eks.cluster_endpoint
  cluster_certificate_authority_data = module.eks.cluster_certificate_authority_data
  jenkins_namespace                  = var.jenkins_namespace
  jenkins_chart_version              = var.jenkins_chart_version
  jenkins_admin_username             = var.jenkins_admin_username
  jenkins_admin_password             = var.jenkins_admin_password
  aws_access_key_id                  = var.aws_access_key_id
  aws_secret_access_key              = var.aws_secret_access_key
  ecr_repository_url                 = module.ecr.repository_url
  git_credentials_username           = var.git_credentials_username
  git_credentials_token              = var.git_credentials_token
  gitops_repository_url              = var.gitops_repository_url
  gitops_repository_branch           = var.gitops_repository_branch
  gitops_values_file                 = var.gitops_values_file
  source_repository_url              = var.source_repository_url
  source_repository_branch           = var.source_repository_branch
  dockerfile_path                    = var.dockerfile_path
  application_context                = var.application_context
  jenkins_ingress_host               = var.jenkins_ingress_host
}

module "argo_cd" {
  source = "./modules/argo_cd"

  cluster_name                       = module.eks.cluster_name
  cluster_endpoint                   = module.eks.cluster_endpoint
  cluster_certificate_authority_data = module.eks.cluster_certificate_authority_data
  namespace                          = var.argocd_namespace
  chart_version                      = var.argocd_chart_version
  argo_cd_hostname                   = var.argocd_hostname
  gitops_repository_url              = var.gitops_repository_url
  gitops_repository_branch           = var.gitops_repository_branch
  gitops_repository_username         = var.git_credentials_username
  gitops_repository_password         = var.git_credentials_token
  application_name                   = var.argocd_application_name
  application_namespace              = var.application_namespace
  application_project                = var.argocd_application_project
  application_path                   = var.argocd_application_path
  application_release_name           = var.argocd_application_release_name
  application_values_file            = var.argocd_application_values_file
}
