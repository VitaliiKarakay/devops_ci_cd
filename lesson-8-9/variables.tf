variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-west-2"
}

variable "backend_bucket_name" {
  description = "Name of the S3 bucket used for Terraform state."
  type        = string
  default     = "your-unique-lesson-8-9-state-bucket"
}

variable "backend_table_name" {
  description = "Name of the DynamoDB table used for Terraform state locking."
  type        = string
  default     = "lesson-8-9-terraform-locks"
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.80.0.0/16"
}

variable "public_subnets" {
  description = "CIDR blocks for public subnets."
  type        = list(string)
  default     = ["10.80.1.0/24", "10.80.2.0/24", "10.80.3.0/24"]
}

variable "private_subnets" {
  description = "CIDR blocks for private subnets."
  type        = list(string)
  default     = ["10.80.11.0/24", "10.80.12.0/24", "10.80.13.0/24"]
}

variable "availability_zones" {
  description = "Availability zones used to place subnets."
  type        = list(string)
  default     = ["us-west-2a", "us-west-2b", "us-west-2c"]
}

variable "vpc_name" {
  description = "Name for the VPC."
  type        = string
  default     = "lesson-8-9-vpc"
}

variable "ecr_name" {
  description = "Name of the ECR repository."
  type        = string
  default     = "lesson-8-9-django-app"
}

variable "scan_on_push" {
  description = "Enable automatic ECR image scan on push."
  type        = bool
  default     = true
}

variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
  default     = "lesson-8-9-eks"
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS cluster."
  type        = string
  default     = "1.29"
}

variable "cluster_role_name" {
  description = "IAM role name for the EKS control plane."
  type        = string
  default     = "lesson-8-9-eks-cluster-role"
}

variable "node_role_name" {
  description = "IAM role name for the EKS managed node group."
  type        = string
  default     = "lesson-8-9-eks-node-role"
}

variable "node_group_name" {
  description = "Name of the EKS managed node group."
  type        = string
  default     = "lesson-8-9-node-group"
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
  description = "EC2 instance types used by the node group."
  type        = list(string)
  default     = ["t3.medium"]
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
  default     = "https://github.com/your-org/django-gitops.git"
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
  description = "Repository URL with the application source code and Jenkinsfile."
  type        = string
  default     = "https://github.com/your-org/devops_ci_cd.git"
}

variable "source_repository_branch" {
  description = "Branch of the source repository built by Jenkins."
  type        = string
  default     = "lesson-8-9"
}

variable "dockerfile_path" {
  description = "Path to the Dockerfile relative to the source repository root."
  type        = string
  default     = "app/Dockerfile"
}

variable "application_context" {
  description = "Build context relative to the source repository root."
  type        = string
  default     = "app"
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
