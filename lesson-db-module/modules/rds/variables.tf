variable "identifier" {
  description = "Base identifier used for the RDS resources."
  type        = string
}

variable "use_aurora" {
  description = "When true, create an Aurora cluster with at least one writer instance. When false, create a single RDS instance."
  type        = bool
  default     = false
}

variable "engine" {
  description = "Database engine. Use postgres for a standalone instance or aurora-postgresql for Aurora."
  type        = string
  default     = "postgres"

  validation {
    condition     = contains(["postgres", "aurora-postgresql"], var.engine)
    error_message = "Supported engines are postgres and aurora-postgresql."
  }
}

variable "engine_version" {
  description = "Database engine version."
  type        = string
  default     = "15.4"
}

variable "instance_class" {
  description = "Instance class used by the RDS instance or Aurora cluster instances."
  type        = string
  default     = "db.t3.medium"
}

variable "db_name" {
  description = "Initial database name."
  type        = string
  default     = "appdb"
}

variable "username" {
  description = "Master username for the database."
  type        = string
  default     = "dbadmin"
}

variable "password" {
  description = "Master password for the database."
  type        = string
  sensitive   = true
  default     = "replace-me-password"
}

variable "port" {
  description = "Database port."
  type        = number
  default     = 5432
}

variable "vpc_id" {
  description = "VPC ID where the database security group will be created."
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs used for the DB subnet group."
  type        = list(string)
}

variable "allowed_cidr_blocks" {
  description = "CIDR blocks allowed to connect to the database."
  type        = list(string)
  default     = []
}

variable "allowed_security_group_ids" {
  description = "Security groups allowed to connect to the database."
  type        = list(string)
  default     = []
}

variable "parameter_group_family" {
  description = "Optional parameter group family override. Leave null to derive it from engine and major version."
  type        = string
  default     = null
}

variable "max_connections" {
  description = "Value for the max_connections database parameter."
  type        = string
  default     = "200"
}

variable "log_statement" {
  description = "Value for the log_statement database parameter."
  type        = string
  default     = "ddl"
}

variable "work_mem" {
  description = "Value for the work_mem database parameter."
  type        = string
  default     = "4096"
}

variable "multi_az" {
  description = "Enable Multi-AZ deployment for the standalone RDS instance."
  type        = bool
  default     = false
}

variable "allocated_storage" {
  description = "Allocated storage in GiB for the standalone RDS instance."
  type        = number
  default     = 20
}

variable "storage_type" {
  description = "Storage type for the standalone RDS instance."
  type        = string
  default     = "gp3"
}

variable "storage_encrypted" {
  description = "Enable storage encryption."
  type        = bool
  default     = true
}

variable "backup_retention_period" {
  description = "Number of days to retain backups."
  type        = number
  default     = 7
}

variable "deletion_protection" {
  description = "Enable deletion protection."
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Skip the final snapshot when destroying the database."
  type        = bool
  default     = true
}

variable "apply_immediately" {
  description = "Apply modifications immediately."
  type        = bool
  default     = true
}

variable "publicly_accessible" {
  description = "Make the standalone RDS instance publicly accessible."
  type        = bool
  default     = false
}

variable "maintenance_window" {
  description = "Preferred maintenance window."
  type        = string
  default     = "Mon:00:00-Mon:03:00"
}

variable "backup_window" {
  description = "Preferred backup window."
  type        = string
  default     = "03:00-06:00"
}

variable "aurora_instance_count" {
  description = "Number of Aurora cluster instances to create."
  type        = number
  default     = 1
}

variable "tags" {
  description = "Common tags applied to created resources."
  type        = map(string)
  default     = {}
}
