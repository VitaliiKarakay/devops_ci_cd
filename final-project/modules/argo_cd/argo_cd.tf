resource "kubernetes_namespace" "this" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "argo_cd" {
  name             = "argocd"
  namespace        = kubernetes_namespace.this.metadata[0].name
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = var.chart_version
  create_namespace = false
  timeout          = 900

  values = [
    templatefile("${path.module}/values.yaml", {
      hostname = var.argo_cd_hostname
    })
  ]

  depends_on = [kubernetes_namespace.this]
}

resource "helm_release" "applications" {
  name             = "argocd-apps"
  namespace        = kubernetes_namespace.this.metadata[0].name
  chart            = "${path.module}/charts/argocd-apps"
  create_namespace = false

  values = [
    yamlencode({
      repositories = [
        {
          name     = "gitops"
          url      = var.gitops_repository_url
          username = var.gitops_repository_username
          password = var.gitops_repository_password
        }
      ]
      applications = [
        {
          name           = var.application_name
          namespace      = kubernetes_namespace.this.metadata[0].name
          project        = var.application_project
          repoURL        = var.gitops_repository_url
          targetRevision = var.gitops_repository_branch
          path           = var.application_path
          releaseName    = var.application_release_name
          valuesFiles    = [var.application_values_file]
          parameters = [
            {
              name  = "secrets.existingSecret"
              value = var.application_secret_name
            }
          ]
          destination = {
            server    = "https://kubernetes.default.svc"
            namespace = var.application_namespace
          }
          syncPolicy = {
            automated = {
              prune    = true
              selfHeal = true
            }
            syncOptions = [
              "CreateNamespace=true"
            ]
          }
        }
      ]
    })
  ]

  depends_on = [helm_release.argo_cd]
}
