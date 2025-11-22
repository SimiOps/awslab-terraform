# ArgoCD Namespace Output
output "argocd_namespace" {
  description = "Kubernetes namespace where ArgoCD is installed"
  value       = kubernetes_namespace.argocd.metadata[0].name
}

# ArgoCD Helm Release Outputs
output "argocd_release_name" {
  description = "Helm release name for ArgoCD"
  value       = helm_release.argocd.name
}

output "argocd_release_version" {
  description = "Version of the ArgoCD Helm chart installed"
  value       = helm_release.argocd.version
}

output "argocd_release_status" {
  description = "Status of the ArgoCD Helm release"
  value       = helm_release.argocd.status
}

# ArgoCD Server Service Information
output "argocd_server_service_name" {
  description = "Name of the ArgoCD server service"
  value       = "${var.argocd_release_name}-server"
}

output "argocd_server_service_namespace" {
  description = "Namespace of the ArgoCD server service"
  value       = kubernetes_namespace.argocd.metadata[0].name
}

# ArgoCD Access Information
output "argocd_server_url" {
  description = "URL to access ArgoCD server"
  value       = "http://${var.argocd_release_name}-server.${kubernetes_namespace.argocd.metadata[0].name}.svc.cluster.local"
}

# Cluster Information
output "cluster_name" {
  description = "Name of the EKS cluster where ArgoCD is deployed"
  value       = var.cluster_name
}

# ArgoCD Application Outputs
output "argocd_application_name" {
  description = "Name of the default ArgoCD Application"
  value       = var.create_default_application ? var.application_name : null
}

output "argocd_application_created" {
  description = "Whether the default ArgoCD Application was created"
  value       = var.create_default_application
}

