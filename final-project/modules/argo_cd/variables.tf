variable "cluster_name" {
  type = string
}

variable "cluster_endpoint" {
  type = string
}

variable "cluster_certificate_authority_data" {
  type = string
}

variable "namespace" {
  type = string
}

variable "chart_version" {
  type = string
}

variable "argo_cd_hostname" {
  type = string
}

variable "gitops_repository_url" {
  type = string
}

variable "gitops_repository_branch" {
  type = string
}

variable "gitops_repository_username" {
  type = string
}

variable "gitops_repository_password" {
  type      = string
  sensitive = true
}

variable "application_name" {
  type = string
}

variable "application_namespace" {
  type = string
}

variable "application_project" {
  type = string
}

variable "application_path" {
  type = string
}

variable "application_release_name" {
  type = string
}

variable "application_values_file" {
  type = string
}

variable "application_secret_name" {
  type = string
}
