output "namespace" {
  description = "Namespace containing the Django application configuration."
  value       = kubernetes_namespace.this.metadata[0].name
}

output "secret_name" {
  description = "Name of the Secret consumed by the Django Helm chart."
  value       = kubernetes_secret_v1.django.metadata[0].name
}
