# Lesson 7: EKS, ECR and Helm

This directory contains Terraform infrastructure and a Helm chart for deploying a Django application to Amazon EKS.

## Structure

```text
lesson-7/
├── main.tf
├── backend.tf
├── variables.tf
├── outputs.tf
├── modules/
│   ├── s3-backend/
│   ├── vpc/
│   ├── ecr/
│   └── eks/
└── charts/
    └── django-app/
        ├── Chart.yaml
        ├── values.yaml
        └── templates/
            ├── deployment.yaml
            ├── service.yaml
            ├── configmap.yaml
            ├── hpa.yaml
            └── ingress.yaml
```

## Terraform modules

- `s3-backend`: S3 bucket with versioning and DynamoDB lock table for Terraform state
- `vpc`: VPC, 3 public subnets, 3 private subnets, Internet Gateway, NAT Gateway and route tables
- `ecr`: ECR repository for the Django image
- `eks`: EKS cluster, IAM roles and managed node group

## Helm chart

The chart deploys:

- `Deployment` with the Django image from ECR
- `Service` of type `LoadBalancer`
- `ConfigMap` connected through `envFrom`
- `HorizontalPodAutoscaler` from 2 to 6 replicas with CPU target 70%

## Before running

Replace placeholder values with real ones in these files:

- `backend.tf`
  - replace `your-unique-lesson-7-state-bucket` with a globally unique S3 bucket name
- `variables.tf`
  - replace default `backend_bucket_name` if you want it to match the real backend bucket name
- `charts/django-app/values.yaml`
  - replace `image.repository` with your real ECR repository URL
  - replace `DJANGO_SECRET_KEY` with a real Django secret key
  - replace `DB_NAME`, `DB_USER`, `DB_PASSWORD`, `DB_HOST`, `DB_PORT` with real database connection values
  - optionally adjust `DJANGO_DEBUG` and `DJANGO_ALLOWED_HOSTS`

If you decide to enable Ingress later, also update:

- `charts/django-app/values.yaml`
  - set `ingress.enabled: true`
  - set real `ingress.host`
  - set `ingress.className`
  - enable `ingress.tls` only if you actually configure TLS

## Terraform commands

```bash
cd lesson-7
terraform init -backend=false
terraform plan
terraform apply
terraform init -reconfigure
```

## Docker image push to ECR

After Terraform creates the repository:

```bash
aws ecr get-login-password --region us-west-2 | docker login --username AWS --password-stdin <account-id>.dkr.ecr.us-west-2.amazonaws.com
docker build -t lesson-7-django-app ../app
docker tag lesson-7-django-app:latest <account-id>.dkr.ecr.us-west-2.amazonaws.com/lesson-7-django-app:latest
docker push <account-id>.dkr.ecr.us-west-2.amazonaws.com/lesson-7-django-app:latest
```

## EKS access

```bash
aws eks update-kubeconfig --region us-west-2 --name lesson-7-eks
kubectl get nodes
```

## Helm deployment

```bash
helm upgrade --install django-app ./charts/django-app
kubectl get all
kubectl get hpa
```
