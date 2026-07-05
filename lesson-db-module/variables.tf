variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-west-2"
}

variable "backend_bucket_name" {
  description = "Name of the S3 bucket used for Terraform state."
  type        = string
  default     = "your-unique-lesson-db-module-state-bucket"
}

variable "backend_table_name" {
  description = "Name of the DynamoDB table used for Terraform state locking."
  type        = string
  default     = "lesson-db-module-terraform-locks"
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnets" {
  description = "CIDR blocks for public subnets."
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24", "10.20.3.0/24"]
}

variable "private_subnets" {
  description = "CIDR blocks for private subnets."
  type        = list(string)
  default     = ["10.20.11.0/24", "10.20.12.0/24", "10.20.13.0/24"]
}

variable "availability_zones" {
  description = "Availability zones used to place subnets."
  type        = list(string)
  default     = ["us-west-2a", "us-west-2b", "us-west-2c"]
}

variable "vpc_name" {
  description = "Name for the VPC."
  type        = string
  default     = "lesson-db-module-vpc"
}

variable "ecr_name" {
  description = "Name of the ECR repository."
  type        = string
  default     = "lesson-db-module-django-app"
}

variable "scan_on_push" {
  description = "Enable automatic ECR image scan on push."
  type        = bool
  default     = true
}

variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
  default     = "lesson-db-module-eks"
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS cluster."
  type        = string
  default     = "1.29"
}

variable "cluster_role_name" {
  description = "IAM role name for the EKS control plane."
  type        = string
  default     = "lesson-db-module-eks-cluster-role"
}

variable "node_role_name" {
  description = "IAM role name for the EKS managed node group."
  type        = string
  default     = "lesson-db-module-eks-node-role"
}

variable "node_group_name" {
  description = "Name of the EKS managed node group."
  type        = string
  default     = "lesson-db-module-node-group"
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

variable "rds_identifier" {
  description = "Base identifier used by the RDS module."
  type        = string
  default     = "lesson-db-module-postgres"
}

variable "rds_use_aurora" {
  description = "When true, deploy Aurora. When false, deploy a standalone RDS instance."
  type        = bool
  default     = false
}

variable "rds_engine" {
  description = "Database engine. Use postgres for standalone mode or aurora-postgresql for Aurora mode."
  type        = string
  default     = "postgres"
}

variable "rds_engine_version" {
  description = "Database engine version."
  type        = string
  default     = "15.4"
}

variable "rds_instance_class" {
  description = "Instance class for the database."
  type        = string
  default     = "db.t3.medium"
}

variable "rds_multi_az" {
  description = "Enable Multi-AZ for the standalone RDS instance."
  type        = bool
  default     = false
}

variable "rds_db_name" {
  description = "Initial database name."
  type        = string
  default     = "appdb"
}

variable "rds_username" {
  description = "Master username."
  type        = string
  default     = "dbadmin"
}

variable "rds_password" {
  description = "Master password."
  type        = string
  sensitive   = true
  default     = "replace-me-password"
}

variable "rds_port" {
  description = "Database port."
  type        = number
  default     = 5432
}

variable "rds_allowed_cidr_blocks" {
  description = "CIDR blocks allowed to connect to the database."
  type        = list(string)
  default     = []
}

variable "rds_allowed_security_group_ids" {
  description = "Security group IDs allowed to connect to the database."
  type        = list(string)
  default     = []
}

variable "rds_parameter_group_family" {
  description = "Optional parameter group family override."
  type        = string
  default     = null
}

variable "rds_max_connections" {
  description = "Value for max_connections."
  type        = string
  default     = "200"
}

variable "rds_log_statement" {
  description = "Value for log_statement."
  type        = string
  default     = "ddl"
}

variable "rds_work_mem" {
  description = "Value for work_mem."
  type        = string
  default     = "4096"
}

variable "rds_allocated_storage" {
  description = "Allocated storage for a standalone RDS instance."
  type        = number
  default     = 20
}

variable "rds_storage_type" {
  description = "Storage type for a standalone RDS instance."
  type        = string
  default     = "gp3"
}

variable "rds_storage_encrypted" {
  description = "Enable storage encryption for the database."
  type        = bool
  default     = true
}

variable "rds_backup_retention_period" {
  description = "Backup retention period in days."
  type        = number
  default     = 7
}

variable "rds_deletion_protection" {
  description = "Enable deletion protection."
  type        = bool
  default     = false
}

variable "rds_skip_final_snapshot" {
  description = "Skip final snapshot on destroy."
  type        = bool
  default     = true
}

variable "rds_apply_immediately" {
  description = "Apply DB changes immediately."
  type        = bool
  default     = true
}

variable "rds_publicly_accessible" {
  description = "Make the standalone RDS instance publicly accessible."
  type        = bool
  default     = false
}

variable "rds_maintenance_window" {
  description = "Preferred maintenance window."
  type        = string
  default     = "Mon:00:00-Mon:03:00"
}

variable "rds_backup_window" {
  description = "Preferred backup window."
  type        = string
  default     = "03:00-06:00"
}

variable "rds_aurora_instance_count" {
  description = "Number of instances in the Aurora cluster."
  type        = number
  default     = 1
}
