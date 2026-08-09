resource "kubernetes_namespace" "this" {
  metadata {
    name = var.namespace
  }
}

resource "kubernetes_secret_v1" "django" {
  metadata {
    name      = var.secret_name
    namespace = kubernetes_namespace.this.metadata[0].name
  }

  data = {
    DJANGO_SECRET_KEY = var.django_secret_key
    DB_NAME           = var.database_name
    DB_USER           = var.database_username
    DB_PASSWORD       = var.database_password
    DB_HOST           = var.database_host
    DB_PORT           = tostring(var.database_port)
  }

  type = "Opaque"
}
