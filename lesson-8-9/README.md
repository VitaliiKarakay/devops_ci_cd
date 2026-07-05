# Lesson 8-9: Jenkins + Helm + Terraform + Argo CD

This directory contains a GitOps CI/CD setup for a Django application on Amazon EKS.

## CI/CD flow

1. Terraform provisions VPC, EKS, ECR, Jenkins and Argo CD.
2. Jenkins runs in Kubernetes and uses a dynamic agent pod with `kaniko`, `git` and `aws-cli`.
3. Jenkins builds the image from `app/Dockerfile` and pushes it to Amazon ECR.
4. Jenkins updates the image tag in a separate GitOps repository and pushes that change to `main`.
5. Argo CD watches the GitOps repository and automatically syncs the Helm release into the cluster.

## Structure

```text
lesson-8-9/
├── backend.tf
├── main.tf
├── outputs.tf
├── variables.tf
├── Jenkinsfile
├── charts/
│   └── django-app/
├── modules/
│   ├── argo_cd/
│   ├── ecr/
│   ├── eks/
│   ├── jenkins/
│   ├── s3-backend/
│   └── vpc/
```

## Before apply

Update placeholders in [backend.tf](/Users/v.karakai/PycharmProjects/devops_ci_cd/lesson-8-9/backend.tf) and [variables.tf](/Users/v.karakai/PycharmProjects/devops_ci_cd/lesson-8-9/variables.tf):

- `backend_bucket_name`
- `aws_access_key_id`
- `aws_secret_access_key`
- `git_credentials_username`
- `git_credentials_token`
- `gitops_repository_url`
- `source_repository_url`
- `jenkins_admin_password`
- `jenkins_ingress_host`
- `argocd_hostname`

The GitOps repository must contain the Helm chart path `charts/django-app/values.yaml`.

## How to apply Terraform

```bash
cd lesson-8-9
terraform init -backend=false
terraform plan
terraform apply
terraform init -reconfigure
```

Then connect to the cluster:

```bash
aws eks update-kubeconfig --region us-west-2 --name lesson-8-9-eks
kubectl get nodes
kubectl get pods -n jenkins
kubectl get pods -n argocd
```

## How to check Jenkins

Port-forward Jenkins:

```bash
kubectl port-forward svc/jenkins 8080:8080 -n jenkins
```

Open `http://localhost:8080`, create a Pipeline job and point it to the repository branch `lesson-8-9`.

The pipeline from [Jenkinsfile](/Users/v.karakai/PycharmProjects/devops_ci_cd/lesson-8-9/Jenkinsfile) does this:

1. Checks out the source repository.
2. Builds and pushes the Docker image to ECR with Kaniko.
3. Clones the GitOps repository.
4. Updates `charts/django-app/values.yaml` with a new image tag.
5. Pushes the change to `main`.

Validation commands:

```bash
aws ecr describe-images --repository-name lesson-8-9-django-app --region us-west-2
```

Confirm that the GitOps repository received a commit on `main`.

## How to check Argo CD

Port-forward Argo CD:

```bash
kubectl port-forward svc/argocd-server 8081:80 -n argocd
kubectl get applications -n argocd
```

Open `http://localhost:8081`.

Initial admin password:

```bash
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 --decode
echo
```

Expected result:

- the `django-app` application is `Healthy`
- the application is `Synced`
- after a Jenkins push to the GitOps repository, Argo CD reconciles the new Helm values automatically

## CI/CD schema

```text
Source repository
    |
    v
 Jenkins
    |
    v
 Amazon ECR
    |
    v
GitOps repository
    |
    v
 Argo CD
    |
    v
 Helm release in EKS
```
