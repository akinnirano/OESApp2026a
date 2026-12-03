provider "kubernetes" {
  config_path = var.kubeconfig_path
}

resource "kubernetes_namespace_v1" "oes" {
  metadata {
    name = "oes"
  }
}

resource "kubernetes_secret_v1" "ghcr" {
  count = var.ghcr_token == "" ? 0 : 1

  metadata {
    name      = "ghcr"
    namespace = kubernetes_namespace_v1.oes.metadata[0].name
  }

  type = "kubernetes.io/dockerconfigjson"

  data = {
    ".dockerconfigjson" = jsonencode({
      auths = {
        "ghcr.io" = {
          username = var.ghcr_username
          password = var.ghcr_token
          auth     = base64encode("${var.ghcr_username}:${var.ghcr_token}")
        }
      }
    })
  }
}

resource "kubernetes_deployment_v1" "oes" {
  metadata {
    name      = "oes"
    namespace = kubernetes_namespace_v1.oes.metadata[0].name
    labels = {
      app = "oes"
    }
  }

  spec {
    replicas = var.replicas

    selector {
      match_labels = {
        app = "oes"
      }
    }

    template {
      metadata {
        labels = {
          app = "oes"
        }
      }

      spec {
        dynamic "image_pull_secrets" {
          for_each = kubernetes_secret_v1.ghcr
          content {
            name = image_pull_secrets.value.metadata[0].name
          }
        }

        container {
          name  = "oes"
          image = var.image

          port {
            name           = "http"
            container_port = 8080
            host_port      = var.host_port
          }

          readiness_probe {
            http_get {
              path = "/"
              port = "http"
            }
            initial_delay_seconds = 20
            period_seconds        = 10
          }

          resources {
            requests = {
              cpu    = "250m"
              memory = "512Mi"
            }
            limits = {
              memory = "1Gi"
            }
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "oes" {
  metadata {
    name      = "oes"
    namespace = kubernetes_namespace_v1.oes.metadata[0].name
  }

  spec {
    type = "ClusterIP"

    selector = {
      app = "oes"
    }

    port {
      name        = "http"
      port        = 8080
      target_port = "http"
    }
  }
}
