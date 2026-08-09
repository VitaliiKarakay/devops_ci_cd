variable "cluster_name" {
  description = "Name of the EKS cluster."
  type        = string
}

variable "cluster_endpoint" {
  description = "Endpoint of the EKS cluster."
  type        = string
}

variable "cluster_certificate_authority_data" {
  description = "Base64 encoded EKS cluster certificate authority data."
  type        = string
}

variable "namespace" {
  description = "Namespace where the Django application is deployed."
  type        = string
}

variable "secret_name" {
  description = "Name of the Kubernetes Secret consumed by the Django chart."
  type        = string
  default     = "django-app-secrets"
}

variable "database_name" {
  description = "Name of the database used by Django."
  type        = string
}

variable "database_username" {
  description = "Username used by Django to connect to RDS."
  type        = string
  sensitive   = true
}

variable "database_password" {
  description = "Password used by Django to connect to RDS."
  type        = string
  sensitive   = true
}

variable "database_host" {
  description = "RDS writer endpoint used by Django."
  type        = string
}

variable "database_port" {
  description = "RDS port used by Django."
  type        = number
}

variable "django_secret_key" {
  description = "Django SECRET_KEY."
  type        = string
  sensitive   = true
}
