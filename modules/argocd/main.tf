data "aws_eks_cluster_auth" "cluster" {
  name = var.cluster_name
}

# Create namespace for ArgoCD
resource "kubernetes_namespace" "argocd" {
  metadata {
    name = var.argocd_namespace
    labels = merge(
      {
        name = var.argocd_namespace
      },
      var.tags
    )
  }

  depends_on = [data.aws_eks_cluster_auth.cluster]
}

# Read the default values.yaml file
locals {
  default_values = yamldecode(file("${path.module}/values.yaml"))
  
  # Merge default values with custom values if provided
  merged_values = var.argocd_values != null ? merge(
    local.default_values,
    var.argocd_values
  ) : local.default_values
}

# Add ArgoCD Helm repository
resource "helm_release" "argocd" {
  name       = var.argocd_release_name
  repository = var.argocd_chart_repository
  chart      = "argo-cd"
  version    = var.argocd_chart_version
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  timeout    = 600

  # Use values.yaml as base and merge with any custom values
  values = [
    yamlencode(local.merged_values)
  ]

  depends_on = [
    kubernetes_namespace.argocd
  ]
}

# Create default ArgoCD Application
resource "kubernetes_manifest" "argocd_application" {
  count = var.create_default_application ? 1 : 0

  manifest = {
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "Application"
    metadata = {
      name      = var.application_name
      namespace = kubernetes_namespace.argocd.metadata[0].name
      finalizers = ["resources-finalizer.argocd.argoproj.io"]
    }
    spec = {
      project = var.application_project
      source = {
        repoURL        = var.application_repo_url
        targetRevision = var.application_target_revision
        path           = var.application_path
      }
      destination = {
        server    = "https://kubernetes.default.svc"
        namespace = var.application_destination_namespace
      }
      syncPolicy = {
        automated = {
          prune    = var.application_sync_policy.automated.prune
          selfHeal = var.application_sync_policy.automated.selfHeal
        }
      }
    }
  }

  # Wait for application to be synced and healthy
  # Note: This may take some time as ArgoCD needs to connect to the repository
  wait {
    fields = {
      "status.sync.status"   = "Synced"
      "status.health.status" = "Healthy"
    }
  }

  depends_on = [
    helm_release.argocd,
    kubernetes_namespace.argocd
  ]
}

