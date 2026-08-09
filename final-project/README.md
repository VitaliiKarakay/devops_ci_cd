# Final DevOps Project

This project combines the previous Terraform modules into one AWS DevOps infrastructure:

- VPC with public and private subnets
- EKS cluster with EBS CSI add-on
- ECR repository for the Django image
- reusable RDS module with standalone RDS or Aurora mode
- Kubernetes Secret wired to the RDS writer endpoint for Django
- database migrations as a Helm pre-install/pre-upgrade Job
- metrics-server for HPA CPU metrics
- Jenkins installed through Helm
- Argo CD installed through Helm
- Prometheus and Grafana installed through `kube-prometheus-stack`
- Django application, Dockerfile, Jenkinsfile and Helm chart

The code is prepared for review and for a real `terraform apply` after replacing placeholders.

## Structure

```text
final-project/
├── bootstrap/
├── main.tf
├── backend.tf
├── outputs.tf
├── variables.tf
├── modules/
│   ├── s3-backend/
│   ├── vpc/
│   ├── ecr/
│   ├── eks/
│   ├── rds/
│   ├── jenkins/
│   ├── argo_cd/
│   └── monitoring/
├── charts/
│   └── django-app/
└── Django/
    ├── app/
    ├── Dockerfile
    ├── Jenkinsfile
    └── docker-compose.yaml
```

## Architecture

Terraform creates the network, EKS, ECR and database first. Helm providers then install Jenkins, Argo CD and monitoring into the cluster.

CI/CD flow:

```text
GitHub source branch final-project
        |
        v
     Jenkins
        |
        | build Django image with Kaniko
        v
       ECR
        |
        | update image tag in GitOps repository
        v
GitOps repository main branch
        |
        v
     Argo CD
        |
        v
 Django Helm release on EKS
```

## Replace Before Run

Before a real AWS run, replace or review these values.

Required placeholders:

- [backend.tf](backend.tf): `your-unique-final-project-state-bucket`
- [variables.tf](variables.tf): `rds_password`
- [variables.tf](variables.tf): `django_secret_key`
- [variables.tf](variables.tf): `jenkins_admin_password`
- [variables.tf](variables.tf): `grafana_admin_password`
- [variables.tf](variables.tf): `aws_access_key_id`
- [variables.tf](variables.tf): `aws_secret_access_key`
- [variables.tf](variables.tf): `git_credentials_username`
- [variables.tf](variables.tf): `git_credentials_token`
- [variables.tf](variables.tf): `gitops_repository_url`
- [variables.tf](variables.tf): `source_repository_url`
- [charts/django-app/values.yaml](charts/django-app/values.yaml): ECR image repository placeholder
- [Django/Jenkinsfile](Django/Jenkinsfile): `ECR_REPOSITORY`
- [Django/Jenkinsfile](Django/Jenkinsfile): `GITOPS_REPOSITORY`

Recommended values to review:

- `aws_region`
- `backend_table_name`
- `vpc_name`
- `cluster_name`
- `ecr_name`
- `cluster_role_name`
- `node_role_name`
- `node_group_name`
- `rds_identifier`
- `rds_db_name`
- `rds_username`
- `rds_allowed_cidr_blocks`
- `jenkins_ingress_host`
- `argocd_hostname`
- `grafana_hostname`

## RDS Or Aurora

Standalone PostgreSQL RDS:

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

The module always creates:

- DB subnet group
- security group
- parameter group with `max_connections`, `log_statement`, `work_mem`

## Terraform Commands

Create the remote state backend before running the main project. The bootstrap root uses local state on its first apply and creates only the S3 bucket and DynamoDB lock table.

```bash
cd final-project/bootstrap
AWS_PROFILE=final-project terraform init
AWS_PROFILE=final-project terraform plan -out=bootstrap.tfplan
AWS_PROFILE=final-project terraform apply bootstrap.tfplan
cp backend.tf.example backend.tf
AWS_PROFILE=final-project terraform init -migrate-state
```

The `bootstrap/backend.tf` file is ignored by Git. After the state migration, deploy the main project:

```bash
cd final-project
AWS_PROFILE=final-project terraform init
AWS_PROFILE=final-project terraform plan
```

Review the plan before applying it. Use a targeted ECR plan if the initial Django image must be pushed before the full infrastructure deployment:

```bash
AWS_PROFILE=final-project terraform plan -target=module.ecr -out=ecr.tfplan
AWS_PROFILE=final-project terraform apply ecr.tfplan
```

After apply:

```bash
aws eks update-kubeconfig --region us-west-2 --name final-project-eks
```

## Kubernetes Checks

```bash
kubectl get nodes
kubectl get all -n jenkins
kubectl get all -n argocd
kubectl get all -n monitoring
kubectl get applications -n argocd
kubectl get deployment metrics-server -n kube-system
kubectl top nodes
kubectl get hpa -n django-app
```

## Post-deployment Screenshots

Follow [docs/post-deploy-screenshots.md](docs/post-deploy-screenshots.md) after deployment. It lists the four screenshots required to demonstrate the RDS connection and migrations, Argo CD health, HPA CPU metrics, and internal-only Jenkins/Argo CD services.

## Port Forwarding

Jenkins:

```bash
kubectl port-forward svc/jenkins 8080:8080 -n jenkins
```

Argo CD:

```bash
kubectl port-forward svc/argocd-server 8081:443 -n argocd
```

Grafana:

```bash
kubectl port-forward svc/monitoring-grafana 3000:80 -n monitoring
```

Prometheus:

```bash
kubectl port-forward svc/monitoring-kube-prometheus-prometheus 9090:9090 -n monitoring
```

## Jenkins Validation

Open `http://localhost:8080`, create or run a Pipeline job from [Django/Jenkinsfile](Django/Jenkinsfile).

Expected pipeline behavior:

- build Django Docker image with Kaniko
- push image to ECR
- update `charts/django-app/values.yaml` in the GitOps repository
- push the tag update to `main`

Check ECR:

```bash
aws ecr describe-images --repository-name final-project-django-app --region us-west-2
```

## Argo CD Validation

Open `https://localhost:8081` after port-forwarding.

Initial admin password:

```bash
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 --decode
echo
```

Expected state:

- `django-app` is `Synced`
- `django-app` is `Healthy`
- a Jenkins commit to the GitOps repository triggers automatic sync

## Monitoring Validation

Open `http://localhost:3000` after port-forwarding Grafana.

Credentials:

- username: `admin`
- password: value of `grafana_admin_password`

Check:

- Kubernetes cluster dashboards are present
- node metrics are visible
- pod and namespace metrics are visible
- Prometheus targets are healthy

## Destroy

Cloud resources cost money. After testing, destroy the environment:

```bash
terraform destroy
```

Important: `terraform destroy` also removes the S3 bucket and DynamoDB table if they are managed by this configuration. If you destroy the backend resources, re-create or reconfigure them before the next `terraform init`.
