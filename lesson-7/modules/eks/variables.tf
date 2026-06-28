variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version."
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs for the EKS control plane."
  type        = list(string)
}

variable "node_subnet_ids" {
  description = "Subnet IDs for the managed node group."
  type        = list(string)
}

variable "cluster_role_name" {
  description = "IAM role name for the EKS cluster."
  type        = string
}

variable "node_role_name" {
  description = "IAM role name for the EKS node group."
  type        = string
}

variable "node_group_name" {
  description = "Managed node group name."
  type        = string
}

variable "desired_size" {
  description = "Desired node count."
  type        = number
}

variable "min_size" {
  description = "Minimum node count."
  type        = number
}

variable "max_size" {
  description = "Maximum node count."
  type        = number
}

variable "instance_types" {
  description = "EC2 instance types for the node group."
  type        = list(string)
}

