variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-west-2"
}

variable "backend_bucket_name" {
  description = "Name of the S3 bucket used for Terraform state."
  type        = string
  default     = "your-unique-final-project-state-bucket"
}

variable "backend_table_name" {
  description = "Name of the DynamoDB table used for Terraform state locking."
  type        = string
  default     = "final-project-terraform-locks"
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
  default     = "final-project-vpc"
}

variable "ecr_name" {
  description = "Name of the ECR repository."
  type        = string
  default     = "final-project-django-app"
}

variable "scan_on_push" {
  description = "Enable automatic ECR image scan on push."
  type        = bool
  default     = true
}

variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
  default     = "final-project-eks"
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS cluster. Update this when AWS retires a version."
  type        = string
  default     = "1.36"
}

variable "cluster_role_name" {
  description = "IAM role name for the EKS control plane."
  type        = string
  default     = "final-project-eks-cluster-role"
}

variable "node_role_name" {
  description = "IAM role name for the EKS managed node group."
  type        = string
  default     = "final-project-eks-node-role"
}

variable "node_group_name" {
  description = "Name of the EKS managed node group."
  type        = string
  default     = "final-project-node-group"
}

variable "node_desired_size" {
  description = "Desired number of worker nodes."
  type        = number
  default     = 3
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
  description = "Free Tier eligible EC2 instance types used by the EKS node group."
  type        = list(string)
  default     = ["t3.small"]
}

variable "rds_identifier" {
  description = "Base identifier used by the RDS module."
  type        = string
  default     = "final-project-postgres"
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
  default     = "15.18"
}

variable "rds_instance_class" {
  description = "Free Tier eligible instance class for the database."
  type        = string
  default     = "db.t3.micro"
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
}

variable "django_secret_key" {
  description = "Django SECRET_KEY stored in the Kubernetes application Secret."
  type        = string
  sensitive   = true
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
  description = "Backup retention period in days. Free Tier accounts allow at most one day."
  type        = number
  default     = 1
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

variable "jenkins_namespace" {
  description = "Namespace where Jenkins will be installed."
  type        = string
  default     = "jenkins"
}

variable "jenkins_chart_version" {
  description = "Version of the Jenkins Helm chart."
  type        = string
  default     = "5.8.104"
}

variable "jenkins_admin_username" {
  description = "Jenkins admin username."
  type        = string
  default     = "admin"
}

variable "jenkins_admin_password" {
  description = "Jenkins admin password."
  type        = string
  sensitive   = true
  default     = "change-me-jenkins-admin-password"
}

variable "jenkins_ingress_host" {
  description = "Optional hostname for Jenkins ingress."
  type        = string
  default     = "jenkins.example.com"
}

variable "aws_access_key_id" {
  description = "AWS access key ID used by Jenkins to push images to ECR."
  type        = string
  sensitive   = true
  default     = "replace-me"
}

variable "aws_secret_access_key" {
  description = "AWS secret access key used by Jenkins to push images to ECR."
  type        = string
  sensitive   = true
  default     = "replace-me"
}

variable "git_credentials_username" {
  description = "Git username used by Jenkins and Argo CD to access the GitOps repository."
  type        = string
  default     = "git"
}

variable "git_credentials_token" {
  description = "Git token or password used by Jenkins and Argo CD."
  type        = string
  sensitive   = true
  default     = "replace-me"
}

variable "gitops_repository_url" {
  description = "Repository URL with the Helm chart managed by Argo CD."
  type        = string
  default     = "https://github.com/your-org/final-project-gitops.git"
}

variable "gitops_repository_branch" {
  description = "Branch of the GitOps repository watched by Argo CD and updated by Jenkins."
  type        = string
  default     = "main"
}

variable "gitops_values_file" {
  description = "Path to the values.yaml file inside the GitOps repository updated by Jenkins."
  type        = string
  default     = "charts/django-app/values.yaml"
}

variable "source_repository_url" {
  description = "Repository URL with this final project source code."
  type        = string
  default     = "https://github.com/your-org/devops_ci_cd.git"
}

variable "source_repository_branch" {
  description = "Branch of the source repository built by Jenkins."
  type        = string
  default     = "final-project"
}

variable "dockerfile_path" {
  description = "Path to the Dockerfile relative to the source repository root."
  type        = string
  default     = "final-project/Django/Dockerfile"
}

variable "application_context" {
  description = "Build context relative to the source repository root."
  type        = string
  default     = "final-project/Django"
}

variable "argocd_namespace" {
  description = "Namespace where Argo CD will be installed."
  type        = string
  default     = "argocd"
}

variable "argocd_chart_version" {
  description = "Version of the Argo CD Helm chart."
  type        = string
  default     = "7.7.16"
}

variable "argocd_hostname" {
  description = "Hostname exposed by Argo CD ingress."
  type        = string
  default     = "argocd.example.com"
}

variable "argocd_application_name" {
  description = "Name of the Argo CD Application resource."
  type        = string
  default     = "django-app"
}

variable "application_namespace" {
  description = "Target Kubernetes namespace for the Django application."
  type        = string
  default     = "django-app"
}

variable "argocd_application_project" {
  description = "Argo CD project used by the application."
  type        = string
  default     = "default"
}

variable "argocd_application_path" {
  description = "Path to the Helm chart in the GitOps repository."
  type        = string
  default     = "charts/django-app"
}

variable "argocd_application_release_name" {
  description = "Helm release name managed by Argo CD."
  type        = string
  default     = "django-app"
}

variable "argocd_application_values_file" {
  description = "Values file used by Argo CD when rendering the chart."
  type        = string
  default     = "values.yaml"
}

variable "monitoring_namespace" {
  description = "Namespace where Prometheus and Grafana will be installed."
  type        = string
  default     = "monitoring"
}

variable "monitoring_chart_version" {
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
  default     = "change-me-grafana-admin-password"
}

variable "grafana_hostname" {
  description = "Optional Grafana hostname for ingress."
  type        = string
  default     = "grafana.example.com"
}
