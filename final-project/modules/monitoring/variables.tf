variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
}

variable "cluster_endpoint" {
  description = "EKS cluster endpoint."
  type        = string
}

variable "cluster_certificate_authority_data" {
  description = "Base64 encoded EKS cluster certificate authority data."
  type        = string
}

variable "namespace" {
  description = "Namespace where Prometheus and Grafana will be installed."
  type        = string
  default     = "monitoring"
}

variable "chart_version" {
  description = "kube-prometheus-stack Helm chart version."
  type        = string
  default     = "61.7.2"
}

variable "metrics_server_chart_version" {
  description = "metrics-server Helm chart version."
  type        = string
  default     = "3.12.2"
}

variable "grafana_admin_password" {
  description = "Grafana admin password."
  type        = string
  sensitive   = true
}

variable "grafana_hostname" {
  description = "Optional Grafana hostname for ingress."
  type        = string
  default     = "grafana.example.com"
}
