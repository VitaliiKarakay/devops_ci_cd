resource "kubernetes_namespace" "this" {
  metadata {
    name = var.jenkins_namespace
  }
}

resource "helm_release" "jenkins" {
  name             = "jenkins"
  namespace        = kubernetes_namespace.this.metadata[0].name
  repository       = "https://charts.jenkins.io"
  chart            = "jenkins"
  version          = var.jenkins_chart_version
  create_namespace = false
  timeout          = 900

  values = [
    templatefile("${path.module}/values.yaml", {
      admin_username           = var.jenkins_admin_username
      admin_password           = var.jenkins_admin_password
      aws_access_key_id        = var.aws_access_key_id
      aws_secret_access_key    = var.aws_secret_access_key
      ecr_repository_url       = var.ecr_repository_url
      git_username             = var.git_credentials_username
      git_token                = var.git_credentials_token
      gitops_repository_url    = var.gitops_repository_url
      gitops_repository_branch = var.gitops_repository_branch
      gitops_values_file       = var.gitops_values_file
      source_repository_url    = var.source_repository_url
      source_repository_branch = var.source_repository_branch
      dockerfile_path          = var.dockerfile_path
      application_context      = var.application_context
      ingress_host             = var.jenkins_ingress_host
      namespace                = var.jenkins_namespace
    })
  ]

  depends_on = [
    kubernetes_namespace.this,
    kubernetes_storage_class_v1.ebs_gp3
  ]
}
