# Post-deployment evidence

Run these commands after `terraform apply` and after Argo CD has synchronized the Django application. Save the terminal or browser screenshots in this directory using the listed names.

## 1. RDS-backed Django application

```bash
kubectl get pods -n django-app
kubectl get job django-app-migrations -n django-app
kubectl logs job/django-app-migrations -n django-app
kubectl get secret django-app-secrets -n django-app
```

Screenshot name: `01-django-rds-and-migrations.png`.

The screenshot must show the application pods are `Running`, the migration Job is `Complete`, and the Secret exists. Do not display Secret data.

## 2. Argo CD application health

```bash
kubectl get applications -n argocd
kubectl describe application django-app -n argocd
```

Screenshot name: `02-argocd-healthy.png`.

The Argo CD UI or terminal output must show `Synced` and `Healthy`.

## 3. HPA metrics

```bash
kubectl get deployment metrics-server -n kube-system
kubectl top nodes
kubectl top pods -n django-app
kubectl get hpa -n django-app
```

Screenshot name: `03-metrics-server-hpa.png`.

The screenshot must show metrics-server is available, `kubectl top` returns CPU values, and the HPA has a CPU target.

## 4. Internal-only administrative services

```bash
kubectl get svc -n jenkins jenkins
kubectl get svc -n argocd argocd-server
```

Screenshot name: `04-internal-admin-services.png`.

Both service types must be `ClusterIP`; neither output may contain an external IP or load balancer hostname.

Use port forwarding to access the UIs without publishing them to the Internet:

```bash
kubectl port-forward svc/jenkins 8080:8080 -n jenkins
kubectl port-forward svc/argocd-server 8081:443 -n argocd
```
