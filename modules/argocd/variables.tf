# EKS Cluster Connection Variables
variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "cluster_endpoint" {
  description = "Endpoint for EKS control plane"
  type        = string
}

variable "cluster_certificate_authority_data" {
  description = "Base64 encoded certificate data required to communicate with the cluster"
  type        = string
  sensitive   = true
}

variable "cluster_security_group_id" {
  description = "Security group ID attached to the EKS cluster"
  type        = string
}

# AWS Configuration
variable "aws_region" {
  description = "AWS region where the EKS cluster is located"
  type        = string
}

# ArgoCD Helm Chart Configuration
variable "argocd_namespace" {
  description = "Kubernetes namespace where ArgoCD will be installed"
  type        = string
  default     = "argocd"
}

variable "argocd_chart_version" {
  description = "Version of the ArgoCD Helm chart to install"
  type        = string
  default     = "7.7.11"  # Latest stable version, update as needed
}

variable "argocd_chart_repository" {
  description = "Helm repository URL for ArgoCD"
  type        = string
  default     = "https://argoproj.github.io/argo-helm"
}

variable "argocd_release_name" {
  description = "Helm release name for ArgoCD"
  type        = string
  default     = "argocd"
}

# ArgoCD Values Configuration
variable "argocd_values" {
  description = "Custom values to pass to the ArgoCD Helm chart. These will be merged with values.yaml"
  type        = any
  default     = null
}

# ArgoCD Application Configuration
variable "create_default_application" {
  description = "Create a default ArgoCD Application for root apps"
  type        = bool
  default     = true
}

variable "application_name" {
  description = "Name of the default ArgoCD Application"
  type        = string
  default     = "root-apps"
}

variable "application_repo_url" {
  description = "Repository URL for the default ArgoCD Application"
  type        = string
  default     = "https://github.com/SimiOps/argocd-applications"
}

variable "application_target_revision" {
  description = "Target revision/branch for the default ArgoCD Application"
  type        = string
  default     = "main"
}

variable "application_path" {
  description = "Path in the repository for the default ArgoCD Application"
  type        = string
  default     = "root-application"
}

variable "application_project" {
  description = "ArgoCD project for the default Application"
  type        = string
  default     = "default"
}

variable "application_destination_namespace" {
  description = "Destination namespace for the default ArgoCD Application"
  type        = string
  default     = "argocd"
}

variable "application_sync_policy" {
  description = "Sync policy for the default ArgoCD Application"
  type = object({
    automated = object({
      prune    = bool
      selfHeal = bool
    })
  })
  default = {
    automated = {
      prune    = true
      selfHeal = true
    }
  }
}

# Common Tags
variable "tags" {
  description = "A map of tags to assign to resources"
  type        = map(string)
  default     = {}
}

