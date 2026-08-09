# Terraform backend bootstrap

This directory is independent from the main Terraform root. Its first `terraform apply` uses local state and creates only the S3 state bucket and DynamoDB lock table.

```bash
AWS_PROFILE=final-project terraform init
AWS_PROFILE=final-project terraform plan -out=bootstrap.tfplan
AWS_PROFILE=final-project terraform apply bootstrap.tfplan
```

After the local-state apply succeeds, copy `backend.tf.example` to `backend.tf` and migrate the bootstrap state to S3:

```bash
cp backend.tf.example backend.tf
AWS_PROFILE=final-project terraform init -migrate-state
```

Do not run the main project until the backend bootstrap state migration has completed.
