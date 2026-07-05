# Lesson DB Module

This directory contains Terraform infrastructure plus a reusable `modules/rds` module that can deploy either:

- a standalone PostgreSQL RDS instance
- an Aurora PostgreSQL cluster with writer instance(s)

The switch is controlled by `use_aurora`.

The module is intentionally built for PostgreSQL-compatible engines because the required parameter set uses PostgreSQL parameters:

- `postgres`
- `aurora-postgresql`

## Module usage

Example for a standalone RDS instance:

```hcl
module "rds" {
  source = "./modules/rds"

  identifier             = "app-postgres"
  use_aurora             = false
  engine                 = "postgres"
  engine_version         = "15.4"
  instance_class         = "db.t3.medium"
  multi_az               = true
  db_name                = "appdb"
  username               = "dbadmin"
  password               = var.rds_password
  vpc_id                 = module.vpc.vpc_id
  subnet_ids             = module.vpc.private_subnet_ids
  allowed_cidr_blocks    = ["10.20.0.0/16"]
  max_connections        = "250"
  log_statement          = "ddl"
  work_mem               = "4096"
  allocated_storage      = 20
  storage_type           = "gp3"
}
```

Example for Aurora:

```hcl
module "rds" {
  source = "./modules/rds"

  identifier            = "app-aurora"
  use_aurora            = true
  engine                = "aurora-postgresql"
  engine_version        = "15.4"
  instance_class        = "db.r6g.large"
  aurora_instance_count = 2
  db_name               = "appdb"
  username              = "dbadmin"
  password              = var.rds_password
  vpc_id                = module.vpc.vpc_id
  subnet_ids            = module.vpc.private_subnet_ids
  allowed_cidr_blocks   = ["10.20.0.0/16"]
}
```

## What the module creates

In both modes:

- `aws_db_subnet_group`
- `aws_security_group`
- parameter group with:
  - `max_connections`
  - `log_statement`
  - `work_mem`

When `use_aurora = false`:

- `aws_db_instance`
- `aws_db_parameter_group`

When `use_aurora = true`:

- `aws_rds_cluster`
- `aws_rds_cluster_instance`
- `aws_rds_cluster_parameter_group`

## Variables

Core variables in `modules/rds/variables.tf`:

- `identifier`: base resource name
- `use_aurora`: toggles Aurora vs standalone instance
- `engine`: `postgres` or `aurora-postgresql`
- `engine_version`: DB engine version
- `instance_class`: instance class
- `multi_az`: only used for standalone RDS
- `db_name`: initial database name
- `username`, `password`: master credentials
- `vpc_id`: VPC where the security group is created
- `subnet_ids`: subnets for the DB subnet group
- `allowed_cidr_blocks`: CIDRs that can reach the DB
- `allowed_security_group_ids`: security groups that can reach the DB
- `parameter_group_family`: optional manual override, otherwise derived from engine version
- `max_connections`, `log_statement`, `work_mem`: base parameter values
- `allocated_storage`, `storage_type`: standalone instance storage settings
- `storage_encrypted`: encryption switch
- `backup_retention_period`: backup retention
- `deletion_protection`: deletion protection switch
- `skip_final_snapshot`: final snapshot behavior
- `apply_immediately`: apply changes immediately
- `publicly_accessible`: only for standalone RDS
- `maintenance_window`, `backup_window`: schedule windows
- `aurora_instance_count`: number of Aurora instances
- `tags`: common tags

## How to switch DB type

Standalone PostgreSQL:

```hcl
rds_use_aurora     = false
rds_engine         = "postgres"
rds_engine_version = "15.4"
rds_instance_class = "db.t3.medium"
rds_multi_az       = true
```

Aurora PostgreSQL:

```hcl
rds_use_aurora            = true
rds_engine                = "aurora-postgresql"
rds_engine_version        = "15.4"
rds_instance_class        = "db.r6g.large"
rds_aurora_instance_count = 2
```

## Root Terraform usage

This project already connects the module in [main.tf](/Users/v.karakai/PycharmProjects/devops_ci_cd/lesson-db-module/main.tf) through:

- VPC private subnets from `module.vpc.private_subnet_ids`
- VPC ID from `module.vpc.vpc_id`

You mostly change only the `rds_*` variables in [variables.tf](/Users/v.karakai/PycharmProjects/devops_ci_cd/lesson-db-module/variables.tf).

## Before running

Replace placeholders and review defaults before running:

- [backend.tf](/Users/v.karakai/PycharmProjects/devops_ci_cd/lesson-db-module/backend.tf): backend bucket name
- [variables.tf](/Users/v.karakai/PycharmProjects/devops_ci_cd/lesson-db-module/variables.tf): `rds_password`

Recommended values to review in [variables.tf](/Users/v.karakai/PycharmProjects/devops_ci_cd/lesson-db-module/variables.tf) before `terraform apply`:

- `backend_table_name` if you want a custom DynamoDB lock table name
- `rds_identifier`
- `rds_db_name`
- `rds_username`
- `rds_allowed_cidr_blocks`
- `rds_engine`
- `rds_engine_version`
- `rds_instance_class`
- `rds_multi_az` for standalone RDS
- `rds_aurora_instance_count` for Aurora
- `vpc_name`
- `cluster_name`
- `ecr_name`
- `cluster_role_name`
- `node_role_name`
- `node_group_name`

Mode-specific checks:

- standalone RDS: set `rds_use_aurora = false` and `rds_engine = "postgres"`
- Aurora: set `rds_use_aurora = true` and `rds_engine = "aurora-postgresql"`

## Commands

```bash
cd lesson-db-module
terraform init -backend=false
terraform plan
terraform apply
terraform init -reconfigure
```
