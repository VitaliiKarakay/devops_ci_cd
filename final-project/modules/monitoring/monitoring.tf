resource "kubernetes_namespace" "this" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "kube_prometheus_stack" {
  name             = "monitoring"
  namespace        = kubernetes_namespace.this.metadata[0].name
  repository       = "https://prometheus-community.github.io/helm-charts"
  chart            = "kube-prometheus-stack"
  version          = var.chart_version
  create_namespace = false
  timeout          = 900

  values = [
    templatefile("${path.module}/values.yaml", {
      grafana_admin_password = var.grafana_admin_password
      grafana_hostname       = var.grafana_hostname
    })
  ]

  depends_on = [kubernetes_namespace.this]
}
