variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-west-2"
}

variable "backend_bucket_name" {
  description = "Name of the S3 bucket used for Terraform state."
  type        = string
  default     = "your-unique-lesson-7-state-bucket"
}

variable "backend_table_name" {
  description = "Name of the DynamoDB table used for Terraform state locking."
  type        = string
  default     = "lesson-7-terraform-locks"
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  description = "CIDR blocks for public subnets."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "private_subnets" {
  description = "CIDR blocks for private subnets."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24", "10.0.13.0/24"]
}

variable "availability_zones" {
  description = "Availability zones used to place subnets."
  type        = list(string)
  default     = ["us-west-2a", "us-west-2b", "us-west-2c"]
}

variable "vpc_name" {
  description = "Name for the VPC."
  type        = string
  default     = "lesson-7-vpc"
}

variable "ecr_name" {
  description = "Name of the ECR repository."
  type        = string
  default     = "lesson-7-django-app"
}

variable "scan_on_push" {
  description = "Enable automatic ECR image scan on push."
  type        = bool
  default     = true
}

variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
  default     = "lesson-7-eks"
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS cluster."
  type        = string
  default     = "1.29"
}

variable "cluster_role_name" {
  description = "IAM role name for the EKS control plane."
  type        = string
  default     = "lesson-7-eks-cluster-role"
}

variable "node_role_name" {
  description = "IAM role name for the EKS managed node group."
  type        = string
  default     = "lesson-7-eks-node-role"
}

variable "node_group_name" {
  description = "Name of the EKS managed node group."
  type        = string
  default     = "lesson-7-node-group"
}

variable "node_desired_size" {
  description = "Desired number of worker nodes."
  type        = number
  default     = 2
}

variable "node_min_size" {
  description = "Minimum number of worker nodes."
  type        = number
  default     = 2
}

variable "node_max_size" {
  description = "Maximum number of worker nodes."
  type        = number
  default     = 3
}

variable "node_instance_types" {
  description = "EC2 instance types used by the EKS node group."
  type        = list(string)
  default     = ["t3.medium"]
}

