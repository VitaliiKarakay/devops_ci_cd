# Lesson 5 Terraform Infrastructure

This directory contains a modular Terraform configuration for AWS. It provisions:

- an S3 bucket for Terraform state
- a DynamoDB table for Terraform state locking
- a VPC with 3 public and 3 private subnets
- an Internet Gateway and a NAT Gateway
- an ECR repository for Docker images

## Structure

```text
lesson-5/
├── main.tf
├── backend.tf
├── variables.tf
├── outputs.tf
├── modules/
│   ├── s3-backend/
│   │   ├── s3.tf
│   │   ├── dynamodb.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── vpc/
│   │   ├── vpc.tf
│   │   ├── routes.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── ecr/
│       ├── ecr.tf
│       ├── variables.tf
│       └── outputs.tf
└── README.md
```

## Commands

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

## Modules

### `s3-backend`

Creates:
- S3 bucket for remote Terraform state
- bucket versioning
- server-side encryption
- public access blocking
- DynamoDB table for state locking

### `vpc`

Creates:
- VPC with DNS support
- 3 public subnets
- 3 private subnets
- Internet Gateway
- 1 NAT Gateway
- public and private route tables with associations

### `ecr`

Creates:
- ECR repository
- image scanning on push
- repository policy

## Notes

`backend.tf` is a backend configuration template. Replace `your-name` with a globally unique S3 bucket name before running `terraform init`. In a real workflow, bootstrap the backend resources first, then re-run `terraform init -reconfigure` to switch local state to S3.
