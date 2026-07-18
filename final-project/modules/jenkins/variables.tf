variable "cluster_name" {
  type = string
}

variable "cluster_endpoint" {
  type = string
}

variable "cluster_certificate_authority_data" {
  type = string
}

variable "jenkins_namespace" {
  type = string
}

variable "jenkins_chart_version" {
  type = string
}

variable "jenkins_admin_username" {
  type = string
}

variable "jenkins_admin_password" {
  type      = string
  sensitive = true
}

variable "aws_access_key_id" {
  type      = string
  sensitive = true
}

variable "aws_secret_access_key" {
  type      = string
  sensitive = true
}

variable "ecr_repository_url" {
  type = string
}

variable "git_credentials_username" {
  type = string
}

variable "git_credentials_token" {
  type      = string
  sensitive = true
}

variable "gitops_repository_url" {
  type = string
}

variable "gitops_repository_branch" {
  type = string
}

variable "gitops_values_file" {
  type = string
}

variable "source_repository_url" {
  type = string
}

variable "source_repository_branch" {
  type = string
}

variable "dockerfile_path" {
  type = string
}

variable "application_context" {
  type = string
}

variable "jenkins_ingress_host" {
  type = string
}
