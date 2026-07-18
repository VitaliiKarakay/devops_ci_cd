output "namespace" {
  description = "Namespace where Jenkins is installed."
  value       = kubernetes_namespace.this.metadata[0].name
}

output "jenkins_url" {
  description = "Cluster-local Jenkins URL."
  value       = "http://jenkins.${kubernetes_namespace.this.metadata[0].name}.svc.cluster.local:8080"
}
