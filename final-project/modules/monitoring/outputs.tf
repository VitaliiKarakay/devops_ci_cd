output "namespace" {
  description = "Namespace where monitoring is installed."
  value       = kubernetes_namespace.this.metadata[0].name
}

output "grafana_service_name" {
  description = "Grafana service name."
  value       = "monitoring-grafana"
}

output "prometheus_service_name" {
  description = "Prometheus service name."
  value       = "monitoring-kube-prometheus-prometheus"
}
