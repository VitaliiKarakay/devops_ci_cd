terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "s3_backend" {
  source      = "./modules/s3-backend"
  bucket_name = var.backend_bucket_name
  table_name  = var.backend_table_name
}

module "vpc" {
  source             = "./modules/vpc"
  vpc_cidr_block     = var.vpc_cidr_block
  public_subnets     = var.public_subnets
  private_subnets    = var.private_subnets
  availability_zones = var.availability_zones
  vpc_name           = var.vpc_name
  cluster_tag        = var.cluster_name
}

module "ecr" {
  source       = "./modules/ecr"
  ecr_name     = var.ecr_name
  scan_on_push = var.scan_on_push
}

module "eks" {
  source             = "./modules/eks"
  cluster_name       = var.cluster_name
  kubernetes_version = var.kubernetes_version
  subnet_ids         = module.vpc.private_subnet_ids
  node_subnet_ids    = module.vpc.private_subnet_ids
  cluster_role_name  = var.cluster_role_name
  node_role_name     = var.node_role_name
  node_group_name    = var.node_group_name
  desired_size       = var.node_desired_size
  min_size           = var.node_min_size
  max_size           = var.node_max_size
  instance_types     = var.node_instance_types

  depends_on = [module.vpc]
}

module "rds" {
  source = "./modules/rds"

  identifier                 = var.rds_identifier
  use_aurora                 = var.rds_use_aurora
  engine                     = var.rds_engine
  engine_version             = var.rds_engine_version
  instance_class             = var.rds_instance_class
  db_name                    = var.rds_db_name
  username                   = var.rds_username
  password                   = var.rds_password
  port                       = var.rds_port
  vpc_id                     = module.vpc.vpc_id
  subnet_ids                 = module.vpc.private_subnet_ids
  allowed_cidr_blocks        = length(var.rds_allowed_cidr_blocks) > 0 ? var.rds_allowed_cidr_blocks : [var.vpc_cidr_block]
  allowed_security_group_ids = var.rds_allowed_security_group_ids
  parameter_group_family     = var.rds_parameter_group_family
  max_connections            = var.rds_max_connections
  log_statement              = var.rds_log_statement
  work_mem                   = var.rds_work_mem
  multi_az                   = var.rds_multi_az
  allocated_storage          = var.rds_allocated_storage
  storage_type               = var.rds_storage_type
  storage_encrypted          = var.rds_storage_encrypted
  backup_retention_period    = var.rds_backup_retention_period
  deletion_protection        = var.rds_deletion_protection
  skip_final_snapshot        = var.rds_skip_final_snapshot
  apply_immediately          = var.rds_apply_immediately
  publicly_accessible        = var.rds_publicly_accessible
  maintenance_window         = var.rds_maintenance_window
  backup_window              = var.rds_backup_window
  aurora_instance_count      = var.rds_aurora_instance_count
  tags = {
    Environment = "lesson-db-module"
  }
}
