variable "vpc_cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
}

variable "public_subnets" {
  description = "CIDR blocks for public subnets."
  type        = list(string)
}

variable "private_subnets" {
  description = "CIDR blocks for private subnets."
  type        = list(string)
}

variable "availability_zones" {
  description = "Availability zones for subnets."
  type        = list(string)
}

variable "vpc_name" {
  description = "Name for the VPC."
  type        = string
}

variable "cluster_tag" {
  description = "Cluster name used for Kubernetes subnet tags."
  type        = string
  default     = "lesson-db-module-eks"
}
