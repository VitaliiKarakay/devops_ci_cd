output "namespace" {
  description = "Namespace where Argo CD is installed."
  value       = kubernetes_namespace.this.metadata[0].name
}

output "argocd_url" {
  description = "Cluster-local Argo CD URL."
  value       = "http://argocd-server.${kubernetes_namespace.this.metadata[0].name}.svc.cluster.local"
}
